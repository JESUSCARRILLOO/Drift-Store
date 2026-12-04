const driftStore = (() => {
  // Configura una ruta del mismo origen cuando esté lista la API Python.
  const apiBase = "/api/store";
  const isDemo = !apiBase;

  async function request(path, { method = "GET", body, requestId, base = apiBase } = {}) {
    const headers = { Accept: "application/json" };
    if (body !== undefined) headers["Content-Type"] = "application/json";
    if (requestId) headers["Idempotency-Key"] = requestId;

    const response = await fetch(base + path, {
      method, headers, credentials: "same-origin", cache: "no-store",
      body: body === undefined ? undefined : JSON.stringify(body)
    });
    if (!response.ok) {
      const error = new Error("Error en la solicitud");
      error.status = response.status;
      throw error;
    }
    if (response.status !== 204) return response.json();
  }

  return {
    isDemo,
    async session() {
      if (isDemo) return driftDemo.session();
      try {
        return (await request("/auth/session")).user;
      } catch (error) {
        if (error.status === 401) return null;
        throw error;
      }
    },
    async signIn(body) {
      if (isDemo) return driftDemo.signIn(body);
      return (await request("/auth/login", { method: "POST", body })).user;
    },
    async register(body) {
      if (isDemo) return driftDemo.register(body);
      return (await request("/auth/register", { method: "POST", body })).user;
    },
    signOut() {
      if (isDemo) return driftDemo.signOut();
      return request("/auth/logout", { method: "POST", body: {} });
    },
    requestPasswordReset(body) {
      if (isDemo) return driftDemo.requestPasswordReset(body);
      return request("/auth/password-reset-requests", { method: "POST", body });
    },
    resetPassword(body) {
      if (isDemo) return driftDemo.resetPassword(body);
      return request("/auth/password-resets", { method: "POST", body });
    },
    async orders() {
      if (isDemo) return driftDemo.orders();
      return (await request("/orders")).orders;
    },
    demoOrder() {
      return driftDemo.createOrder();
    },
    async requestReturn(orderId, body, requestId) {
      if (isDemo) return driftDemo.requestReturn(orderId, body, requestId);
      return (await request(`/orders/${encodeURIComponent(orderId)}/returns`, {
        method: "POST", body, requestId
      })).order;
    },
    checkout(items, requestId) {
      if (isDemo) {
        return request("/api/create-checkout-session", { method: "POST", body: { items }, base: "" });
      }
      return request("/checkout-sessions", { method: "POST", body: { items }, requestId });
    }
  };
})();
