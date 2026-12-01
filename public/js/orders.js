const ordersStatus = document.getElementById("orders-status");
const guestPanel = document.getElementById("orders-guest");
const ordersContent = document.getElementById("orders-content");
const ordersList = document.getElementById("orders-list");
const emptyOrders = document.getElementById("orders-empty");
const retryOrders = document.getElementById("orders-retry");
const demoTools = document.getElementById("orders-demo-tools");
const createDemo = document.getElementById("orders-demo-create");
const orderTemplate = document.getElementById("order-template");
const returnItemTemplate = document.getElementById("return-item-template");
const returnDialog = document.getElementById("return-dialog");
const returnForm = document.getElementById("return-form");
const returnOrderLabel = document.getElementById("return-order");
const returnItems = document.getElementById("return-items");
const returnStatus = document.getElementById("return-status");
const returnSubmit = returnForm.querySelector('[type="submit"]');
const moneyFormat = new Intl.NumberFormat("es-MX", { style: "currency", currency: "MXN" });
const dateFormat = new Intl.DateTimeFormat("es-MX", { dateStyle: "medium" });
const statusLabels = new Map(Object.entries({
  pending_payment: "Pago pendiente", paid: "Pagado", processing: "En preparación",
  partially_shipped: "Envío parcial", shipped: "Enviado", delivered: "Entregado",
  cancelled: "Cancelado", refunded: "Reembolsado", partially_refunded: "Reembolso parcial",
  pending: "Pendiente", label_created: "Guía generada", in_transit: "En tránsito",
  out_for_delivery: "En reparto", failed_delivery: "Entrega fallida", returned_to_sender: "Devuelto al remitente",
  requested: "Solicitada", approved: "Aprobada", rejected: "Rechazada",
  received: "Recibida", inspected: "Revisada", closed: "Cerrada"
}));
let visibleOrders = [];
let activeReturn = null;
let returnAttempt = null;
let ordersLoad = 0;

function statusLabel(status) {
  return statusLabels.get(status) || "Estado por confirmar";
}

function displayReference(reference) {
  return driftStore.isDemo ? reference.replace(/(^|-)DEMO-/g, "$1") : reference;
}

function lineText(item, quantity = item.quantity) {
  return `${item.name} · Talla ${item.size} MX · Cantidad ${quantity}`;
}

function appendText(parent, tag, value) {
  const node = document.createElement(tag);
  node.textContent = value;
  parent.append(node);
  return node;
}

function renderPackageItems(parent, order, lines) {
  if (!lines?.length) return;
  const list = document.createElement("ul");
  list.className = "order-lines";
  for (const line of lines) {
    const item = order.items.find(entry => entry.id === line.orderItemId);
    if (item) appendText(list, "li", lineText(item, line.quantity));
  }
  if (list.childElementCount) parent.append(list);
}

function renderShipment(parent, order, shipment) {
  const row = document.createElement("li");
  const carrier = driftStore.isDemo && shipment.carrier === "Paquetería de ejemplo"
    ? "Paquetería"
    : shipment.carrier;
  appendText(row, "strong", [carrier, statusLabel(shipment.status)].filter(Boolean).join(" · "));
  if (shipment.trackingNumber) {
    const tracking = `Guía ${displayReference(shipment.trackingNumber)}`;
    const url = URL.canParse(shipment.trackingUrl) ? new URL(shipment.trackingUrl) : null;
    if (url?.protocol === "https:") {
      const link = appendText(row, "a", tracking);
      link.className = "service-link";
      link.href = url.href;
    } else {
      appendText(row, "p", tracking);
    }
  }
  renderPackageItems(row, order, shipment.items);
  parent.append(row);
}

function renderReturn(parent, order, record) {
  const row = document.createElement("li");
  appendText(row, "strong", `${displayReference(record.number)} · ${statusLabel(record.status)}`);
  renderPackageItems(row, order, record.items);
  parent.append(row);
}

function renderOrders(orders, openId) {
  visibleOrders = orders;
  ordersList.replaceChildren();
  emptyOrders.hidden = orders.length > 0;
  const pickedId = orders.find(order => order.id === openId)?.id ?? orders[0]?.id;
  for (const order of orders) {
    const card = orderTemplate.content.firstElementChild.cloneNode(true);
    card.open = order.id === pickedId;
    card.dataset.orderId = order.id;
    card.querySelector("[data-order-number]").textContent = displayReference(order.number);
    const date = card.querySelector("[data-order-date]");
    date.dateTime = order.createdAt;
    date.textContent = dateFormat.format(new Date(order.createdAt));
    card.querySelector("[data-order-status]").textContent = statusLabel(order.status);
    card.querySelector("[data-order-total]").textContent = moneyFormat.format(order.total);

    const products = card.querySelector("[data-order-items]");
    for (const item of order.items) appendText(products, "li", lineText(item));
    const shipments = card.querySelector("[data-order-shipments]");
    for (const shipment of order.shipments) renderShipment(shipments, order, shipment);
    card.querySelector("[data-order-no-shipments]").hidden = order.shipments.length > 0;
    const returns = card.querySelector("[data-order-returns]");
    for (const record of order.returns) renderReturn(returns, order, record);
    card.querySelector("[data-order-no-returns]").hidden = order.returns.length > 0;

    const button = card.querySelector("[data-order-return]");
    button.hidden = !order.canRequestReturn || !order.items.some(item => item.returnableQuantity > 0);
    if (!button.hidden) button.addEventListener("click", () => openReturnForm(order));
    ordersList.append(card);
  }
  createDemo.hidden = orders.some(order => order.id === "demo");
}

function showGuest() {
  guestPanel.hidden = false;
  ordersContent.hidden = true;
  ordersList.replaceChildren();
  ordersStatus.textContent = "";
  if (returnDialog.open) returnDialog.close();
}

async function loadOrders() {
  const load = ++ordersLoad;
  guestPanel.hidden = true;
  ordersContent.hidden = true;
  retryOrders.hidden = true;
  ordersStatus.textContent = "Cargando tus pedidos…";
  try {
    const user = await driftStore.session();
    if (load !== ordersLoad) return;
    if (!user) {
      showGuest();
      return;
    }
    const orders = await driftStore.orders();
    if (load !== ordersLoad) return;
    const openId = new URLSearchParams(location.search).get("pedido");
    renderOrders(orders, openId);
    demoTools.hidden = !driftStore.isDemo;
    ordersContent.hidden = false;
    ordersStatus.textContent = "";
  } catch (error) {
    if (load !== ordersLoad) return;
    if (error.status === 401) showGuest();
    else {
      retryOrders.hidden = false;
      ordersStatus.textContent = "No se pudieron cargar tus pedidos.";
    }
  }
}

function openReturnForm(order) {
  activeReturn = order.id;
  returnOrderLabel.textContent = `Pedido ${displayReference(order.number)}`;
  returnStatus.textContent = "";
  returnForm.reset();
  returnItems.replaceChildren();
  for (const item of order.items) {
    if (item.returnableQuantity < 1) continue;
    const row = returnItemTemplate.content.firstElementChild.cloneNode(true);
    row.dataset.orderItemId = item.id;
    row.querySelector("[data-return-name]").textContent = lineText(item, item.returnableQuantity);
    const quantity = row.querySelector("[data-return-quantity]");
    const condition = row.querySelector("[data-return-condition]");
    quantity.max = item.returnableQuantity;
    quantity.addEventListener("input", () => { condition.disabled = !(quantity.valueAsNumber > 0); });
    returnItems.append(row);
  }
  returnDialog.showModal();
}

retryOrders.addEventListener("click", loadOrders);
createDemo.addEventListener("click", () => {
  try {
    const order = driftStore.demoOrder();
    renderOrders([order], order.id);
    ordersList.querySelector("summary").focus();
  } catch (error) {
    if (error.status === 401) showGuest();
    else ordersStatus.textContent = "No se pudo mostrar el pedido.";
  }
});
document.getElementById("return-close").addEventListener("click", () => {
  if (!returnSubmit.disabled) returnDialog.close();
});
returnDialog.addEventListener("cancel", event => {
  if (returnSubmit.disabled) event.preventDefault();
});

returnForm.addEventListener("submit", async event => {
  event.preventDefault();
  if (returnSubmit.disabled) return;
  const items = Array.from(returnItems.children, row => ({
    orderItemId: row.dataset.orderItemId,
    quantity: row.querySelector("[data-return-quantity]").valueAsNumber,
    condition: row.querySelector("[data-return-condition]").value
  })).filter(item => item.quantity > 0);
  const reason = returnForm.elements.reason.value.trim();
  if (!items.length || !reason) {
    returnStatus.textContent = "Selecciona al menos un par e indica el motivo.";
    if (!reason) returnForm.elements.reason.focus();
    return;
  }
  const body = { items, reason };
  const orderId = activeReturn;
  const fingerprint = JSON.stringify({ orderId, body });
  if (returnAttempt?.fingerprint !== fingerprint) {
    returnAttempt = { fingerprint, id: crypto.randomUUID() };
  }
  const load = ordersLoad;
  returnSubmit.disabled = true;
  returnStatus.textContent = "";
  try {
    const updated = await driftStore.requestReturn(orderId, body, returnAttempt.id);
    returnAttempt = null;
    if (load !== ordersLoad) return;
    returnDialog.close();
    renderOrders(visibleOrders.map(order => order.id === orderId ? updated : order), orderId);
    ordersStatus.textContent = "Solicitud de devolución recibida.";
    for (const card of ordersList.children) {
      if (card.dataset.orderId === orderId) card.querySelector("summary").focus();
    }
  } catch (error) {
    if (load !== ordersLoad) return;
    if (error.status === 401) showGuest();
    else returnStatus.textContent = [409, 422].includes(error.status)
      ? "La devolución ya no está disponible para alguno de los pares. Revisa el pedido."
      : "No se pudo enviar la solicitud. Intenta de nuevo.";
  } finally {
    returnSubmit.disabled = false;
  }
});

window.addEventListener("storage", event => {
  if (!driftStore.isDemo) return;
  if (event.key === "drift_current_user" && returnDialog.open) returnDialog.close();
  if (["drift_current_user", "drift_demo_orders"].includes(event.key)) loadOrders();
});
window.addEventListener("pageshow", event => {
  if (event.persisted) loadOrders();
});
loadOrders();
