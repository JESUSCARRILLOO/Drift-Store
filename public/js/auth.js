const authModal = document.getElementById("auth-modal");
const accountBtn = document.getElementById("account-btn");
const accountLabel = document.getElementById("account-label");
const authClose = document.getElementById("auth-close");
const loginForm = document.getElementById("login-form");
const registerForm = document.getElementById("register-form");
const loginMsg = document.getElementById("login-msg");
const registerMsg = document.getElementById("register-msg");
const loginSubmit = loginForm.querySelector('[type="submit"]');
const registerSubmit = registerForm.querySelector('[type="submit"]');
const tabBtns = authModal.querySelectorAll(".tab-btn");
const authTabs = authModal.querySelector(".auth-tabs");
const accountMenu = document.getElementById("account-menu");
const accountGreeting = document.getElementById("account-greeting");
const signOutButton = document.getElementById("account-sign-out");
const accountMessage = document.getElementById("account-message");
const accountIntent = new URLSearchParams(location.search).get("cuenta");
const accountDestination = { pedidos: "orders.html", pago: "checkout.html" };
let accountUser = null;
let accountView = "login";
let accountUpdate = 0;

function closeAuth() { authModal.close(); }

function setAccountUser(user) {
  accountUser = user;
  const name = user?.firstName || user?.name || "";
  const label = name ? `Hola, ${name}` : "Cuenta";
  accountLabel.textContent = label;
  accountGreeting.textContent = label;
}

function showAccountView(view) {
  accountView = view;
  for (const tab of tabBtns) {
    const active = tab.dataset.tab === view;
    tab.classList.toggle("active", active);
    tab.setAttribute("aria-pressed", String(active));
  }
  authModal.classList.toggle("auth-register", view === "register");
  authTabs.hidden = view === "account";
  loginForm.classList.toggle("hidden", view !== "login");
  registerForm.classList.toggle("hidden", view !== "register");
  accountMenu.classList.toggle("hidden", view !== "account");
  authModal.scrollTop = 0;
}

function openAccount() {
  showAccountView(accountUser ? "account" : "login");
  if (!authModal.open) authModal.showModal();
  if (accountUser) accountMenu.querySelector("a").focus();
}

function finishSignIn(user) {
  accountUpdate++;
  setAccountUser(user);
  closeAuth();
  if (Object.hasOwn(accountDestination, accountIntent)) location.assign(accountDestination[accountIntent]);
}

async function refreshAccount() {
  const update = ++accountUpdate;
  try {
    const user = await driftStore.session();
    if (update !== accountUpdate) return;
    setAccountUser(user);
    if (authModal.open && (accountView === "account") !== Boolean(accountUser)) openAccount();
  } catch {
    if (update === accountUpdate && authModal.open) {
      loginMsg.textContent = "No se pudo comprobar tu sesión. Intenta de nuevo.";
    }
  }
}

accountBtn.addEventListener("click", openAccount);
signOutButton.addEventListener("click", async () => {
  signOutButton.disabled = true;
  accountMessage.textContent = "";
  try {
    await driftStore.signOut();
    accountUpdate++;
    setAccountUser(null);
    closeAuth();
  } catch {
    accountMessage.textContent = "No se pudo cerrar la sesión. Intenta de nuevo.";
  } finally {
    signOutButton.disabled = false;
  }
});

authClose.addEventListener("click", closeAuth);
authModal.addEventListener("click", event => {
  if (event.target !== authModal) return;
  const bounds = authModal.getBoundingClientRect();
  if (event.clientX < bounds.left || event.clientX > bounds.right ||
      event.clientY < bounds.top || event.clientY > bounds.bottom) {
    closeAuth();
  }
});

for (const tab of tabBtns) {
  tab.addEventListener("click", () => showAccountView(tab.dataset.tab));
}

document.getElementById("register-demo-note").hidden = !driftStore.isDemo;

registerForm.addEventListener("submit", async e => {
  e.preventDefault();
  registerMsg.textContent = "";
  const fields = new FormData(registerForm);
  const firstName = fields.get("register-name").trim();
  const lastName = fields.get("register-last-name").trim();
  const email = fields.get("register-email").trim().toLowerCase();
  const password = fields.get("register-password");
  const rawPhone = fields.get("phone").trim();
  const phone = rawPhone.replace(/^\+52/, "").replace(/[\s()-]/g, "");
  const shippingAddress = {
    country: "MX",
    state: fields.get("state"),
    municipality: fields.get("municipality").trim(),
    locality: fields.get("locality").trim(),
    neighborhood: fields.get("neighborhood").trim(),
    postalCode: fields.get("postalCode"),
    street: fields.get("street").trim(),
    exteriorNumber: fields.get("exteriorNumber").trim(),
    interiorNumber: fields.get("interiorNumber").trim(),
    references: fields.get("references").trim()
  };

  const requiredTextFields = ["register-name", "register-last-name", "municipality", "locality", "neighborhood", "street", "exteriorNumber"];
  const emptyField = requiredTextFields.find(field => !fields.get(field).trim());
  if (emptyField) {
    registerMsg.textContent = "Completa el campo marcado con datos válidos.";
    registerForm.elements.namedItem(emptyField).focus();
    return;
  }

  if (!/^\d{10}$/.test(phone)) {
    registerMsg.textContent = "Escribe un teléfono válido de 10 dígitos.";
    registerForm.elements.phone.focus();
    return;
  }

  if (registerSubmit.disabled) return;
  registerSubmit.disabled = true;
  try {
    const user = await driftStore.register({ firstName, lastName, email, password, phone: "+52" + phone, shippingAddress });
    registerForm.reset();
    finishSignIn(user);
  } catch (error) {
    registerMsg.textContent = error.status === 409 && driftStore.isDemo
      ? "Ya existe una cuenta de prueba con ese correo."
      : "No se pudo crear la cuenta. Revisa los datos e intenta de nuevo.";
  } finally {
    registerSubmit.disabled = false;
  }
});

loginForm.addEventListener("submit", async e => {
  e.preventDefault();
  loginMsg.textContent = "";
  const fields = new FormData(loginForm);
  const email = fields.get("login-email").trim().toLowerCase();
  const password = fields.get("login-password");
  if (loginSubmit.disabled) return;
  loginSubmit.disabled = true;
  try {
    const user = await driftStore.signIn({ email, password });
    loginForm.reset();
    finishSignIn(user);
  } catch (error) {
    loginMsg.textContent = error.status === 401
      ? "Correo o contraseña incorrectos."
      : "No se pudo iniciar sesión. Intenta de nuevo.";
  } finally {
    loginSubmit.disabled = false;
  }
});

loginSubmit.disabled = false;
registerSubmit.disabled = false;
refreshAccount().then(() => {
  if (accountUser && Object.hasOwn(accountDestination, accountIntent)) {
    location.assign(accountDestination[accountIntent]);
  } else if (Object.hasOwn(accountDestination, accountIntent) || accountIntent === "entrar") {
    openAccount();
  }
});
window.addEventListener("storage", event => {
  if (driftStore.isDemo && event.key === "drift_current_user") refreshAccount();
});
window.addEventListener("pageshow", event => {
  if (event.persisted) refreshAccount();
});
