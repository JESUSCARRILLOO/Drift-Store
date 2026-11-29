const driftDemo = (() => {
  const accountsKey = "drift_users";
  const sessionKey = "drift_current_user";
  const ordersKey = "drift_demo_orders";
  const resetKey = "drift_demo_password_reset";
  const encodeHex = bytes => Array.from(bytes, byte => byte.toString(16).padStart(2, "0")).join("");

  function fail(status) {
    const error = new Error("Error en la demostración");
    error.status = status;
    throw error;
  }

  function read(storage, key, fallback) {
    try {
      return JSON.parse(storage.getItem(key)) ?? fallback;
    } catch {
      return fallback;
    }
  }

  function write(storage, key, value) {
    storage.setItem(key, JSON.stringify(value));
  }

  async function hashPassword(password, salt) {
    const encoder = new TextEncoder();
    const key = await crypto.subtle.importKey("raw", encoder.encode(password), "PBKDF2", false, ["deriveBits"]);
    const hash = await crypto.subtle.deriveBits({
      name: "PBKDF2", salt: encoder.encode(salt), iterations: 600000, hash: "SHA-256"
    }, key, 256);
    return encodeHex(new Uint8Array(hash));
  }

  async function credentials(password) {
    const salt = encodeHex(crypto.getRandomValues(new Uint8Array(16)));
    return { salt, passwordHash: await hashPassword(password, salt) };
  }

  function session() {
    return read(localStorage, sessionKey, null);
  }

  function startSession({ name, firstName, lastName, email, phone, shippingAddress }) {
    const user = { name, firstName, lastName, email, phone, shippingAddress };
    write(localStorage, sessionKey, user);
    return user;
  }

  function currentOrders() {
    const email = session()?.email;
    if (!email) fail(401);
    return read(localStorage, ordersKey, []).filter(order => order.email === email);
  }

  function saveOrder(email, order) {
    const saved = read(localStorage, ordersKey, []);
    const index = saved.findIndex(entry => entry.email === email && entry.order.id === order.id);
    const entry = { email, order };
    if (index === -1) saved.push(entry);
    else saved[index] = entry;
    write(localStorage, ordersKey, saved);
    return order;
  }

  return {
    session,
    async register({ password, ...profile }) {
      const passwordData = await credentials(password);
      const accounts = read(localStorage, accountsKey, []);
      if (accounts.some(user => user.email === profile.email)) fail(409);
      const user = { ...profile, name: `${profile.firstName} ${profile.lastName}`, ...passwordData };
      write(localStorage, accountsKey, [...accounts, user]);
      return startSession(user);
    },
    async signIn({ email, password }) {
      const accounts = read(localStorage, accountsKey, []);
      const user = accounts.find(account => account.email === email);
      if (!user) fail(401);
      if (user.passwordHash) {
        if (await hashPassword(password, user.salt) !== user.passwordHash) fail(401);
      } else {
        if (user.password !== password) fail(401);
        const passwordData = await credentials(password);
        const latest = read(localStorage, accountsKey, []);
        const legacy = latest.find(account => account.email === email);
        if (legacy?.password !== password) fail(401);
        delete legacy.password;
        Object.assign(legacy, passwordData);
        write(localStorage, accountsKey, latest);
      }
      return startSession(user);
    },
    signOut() {
      localStorage.removeItem(sessionKey);
    },
    requestPasswordReset({ email }) {
      const accounts = read(localStorage, accountsKey, []);
      sessionStorage.removeItem(resetKey);
      if (!accounts.some(user => user.email === email)) return {};
      const token = encodeHex(crypto.getRandomValues(new Uint8Array(32)));
      write(sessionStorage, resetKey, { email, token, expiresAt: Date.now() + 15 * 60 * 1000 });
      return { previewUrl: `account-recovery.html#token=${token}` };
    },
    async resetPassword({ token, password }) {
      const reset = read(sessionStorage, resetKey, null);
      if (!reset || reset.token !== token || reset.expiresAt <= Date.now()) fail(400);
      const passwordData = await credentials(password);
      const activeReset = read(sessionStorage, resetKey, null);
      if (activeReset?.token !== token || activeReset.expiresAt <= Date.now()) fail(400);
      const accounts = read(localStorage, accountsKey, []);
      const user = accounts.find(account => account.email === reset.email);
      if (!user) fail(400);
      delete user.password;
      Object.assign(user, passwordData);
      write(localStorage, accountsKey, accounts);
      sessionStorage.removeItem(resetKey);
      if (session()?.email === reset.email) localStorage.removeItem(sessionKey);
    },
    orders() {
      return currentOrders().map(entry => entry.order);
    },
    createOrder() {
      const existing = currentOrders().find(entry => entry.order.id === "demo");
      if (existing) return existing.order;
      return saveOrder(session().email, {
        id: "demo", number: "DRIFT-DEMO-001", createdAt: new Date().toISOString(),
        status: "delivered", total: 4598, canRequestReturn: true,
        items: [
          { id: "pair-1", name: "Nike Air Force 1 '07", size: 26, quantity: 1, returnableQuantity: 1 },
          { id: "pair-2", name: "Adidas Samba OG", size: 27, quantity: 1, returnableQuantity: 1 }
        ],
        shipments: [
          { id: "parcel-1", status: "delivered", carrier: "Paquetería de ejemplo", trackingNumber: "DEMO-101",
            items: [{ orderItemId: "pair-1", quantity: 1 }] },
          { id: "parcel-2", status: "delivered", carrier: "Paquetería de ejemplo", trackingNumber: "DEMO-102",
            items: [{ orderItemId: "pair-2", quantity: 1 }] }
        ],
        returns: []
      });
    },
    requestReturn(orderId, { items, reason }, requestId) {
      const entry = currentOrders().find(({ order }) => order.id === orderId);
      if (!entry) fail(404);
      const { email, order } = entry;
      if (order.returns.some(record => record.id === requestId)) return order;
      if (!order.canRequestReturn || !items.length || !reason || reason.length > 255) fail(422);
      const selected = new Set();
      for (const { orderItemId, quantity } of items) {
        const line = order.items.find(item => item.id === orderItemId);
        if (!line || selected.has(orderItemId) || !Number.isInteger(quantity)
          || quantity < 1 || quantity > line.returnableQuantity) fail(409);
        selected.add(orderItemId);
        line.returnableQuantity -= quantity;
      }
      order.canRequestReturn = order.items.some(item => item.returnableQuantity > 0);
      order.returns.push({
        id: requestId, number: `DEV-DEMO-${order.returns.length + 1}`, status: "requested",
        createdAt: new Date().toISOString(), items
      });
      return saveOrder(email, order);
    }
  };
})();
