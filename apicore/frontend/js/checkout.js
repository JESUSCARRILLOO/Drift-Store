const order = document.getElementById("checkout-order");
const empty = document.getElementById("checkout-empty");
const form = document.getElementById("checkout-form");
const itemsEl = document.getElementById("checkout-items");
const continueButton = document.getElementById("checkout-continue");
const statusEl = document.getElementById("checkout-status");
const signInLink = document.getElementById("checkout-sign-in");
let items = [];
let shippingIncluded = false;
let hasMissingSizes = false;
const missingSizeMessage = "Retira los pares sin talla del carrito y vuelve a agregarlos con talla.";
let submitting = false;
let checkoutAttempt = null;

function renderOrder() {
  const cart = getCartItems();
  hasMissingSizes = cart.some(item => item.size === null);
  items = [];
  itemsEl.replaceChildren();
  let subtotal = 0;

  for (const { product, qty, size } of cart) {
    items.push({ id: product.id, qty, size });
    const amount = product.price * qty;
    subtotal += amount;
    const row = document.createElement("li");
    const name = document.createElement("span");
    const price = document.createElement("span");
    name.textContent = `${product.name} · ${size === null ? "Sin talla" : `Talla ${size} MX`} × ${qty}`;
    price.textContent = formatMXN(amount);
    row.append(name, price);
    itemsEl.append(row);
  }

  shippingIncluded = subtotal > 999;
  order.hidden = items.length === 0;
  empty.hidden = !order.hidden;
  continueButton.disabled = submitting || !shippingIncluded || hasMissingSizes;
  if (hasMissingSizes) statusEl.textContent = missingSizeMessage;
  else if (statusEl.textContent === missingSizeMessage) statusEl.textContent = "";
  document.getElementById("checkout-subtotal").textContent = formatMXN(subtotal);
  document.getElementById("checkout-shipping").textContent = shippingIncluded ? "Gratis" : "Por confirmar";
  document.getElementById("checkout-total").textContent = shippingIncluded ? formatMXN(subtotal) : "Por confirmar";
}

form.addEventListener("submit", async (event) => {
  event.preventDefault();
  if (submitting || !shippingIncluded || hasMissingSizes || new FormData(form).get("method") !== "card") return;

  submitting = true;
  continueButton.disabled = true;
  signInLink.hidden = true;
  statusEl.textContent = driftStore.isDemo ? "Abriendo Stripe…" : "Registrando tu pedido…";
  try {
    const fingerprint = JSON.stringify(items);
    if (!driftStore.isDemo && checkoutAttempt?.fingerprint !== fingerprint) {
      checkoutAttempt = { fingerprint, id: crypto.randomUUID() };
    }
    const { url } = await driftStore.checkout(items, checkoutAttempt?.id);
    // Pago simulado: la API responde con una página de este mismo sitio (orders.html?pedido=ID)
    const redirect = new URL(url, window.location.origin);
    if (redirect.origin !== "https://checkout.stripe.com" && redirect.origin !== window.location.origin) {
      throw new Error("Invalid checkout URL");
    }
    window.location.assign(redirect.href);
  } catch (error) {
    submitting = false;
    continueButton.disabled = !shippingIncluded || hasMissingSizes;
    if (!driftStore.isDemo && error.status === 401) {
      statusEl.textContent = "Inicia sesión para guardar el pedido en tu cuenta.";
      signInLink.hidden = false;
    } else if (!driftStore.isDemo && error.status === 409) {
      statusEl.textContent = "Ya no hay existencias suficientes de algún par del carrito.";
    } else if (!driftStore.isDemo && error.status === 422) {
      statusEl.textContent = "Hace falta un domicilio de envío válido para continuar.";
    } else {
      statusEl.textContent = "No se pudo iniciar el pago. Intenta de nuevo.";
    }
  }
});

window.addEventListener("storage", renderOrder);
window.addEventListener("pageshow", () => {
  submitting = false;
  signInLink.hidden = true;
  statusEl.textContent = new URLSearchParams(window.location.search).has("canceled")
    ? "El pago se canceló. Puedes intentarlo de nuevo."
    : "";
  renderOrder();
});
renderOrder();
