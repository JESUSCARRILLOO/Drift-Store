// Carrito y favoritos guardados en el navegador (localStorage)
function getCart() {
  return JSON.parse(localStorage.getItem("drift_cart") || "{}");
}
function saveCart(cart) {
  localStorage.setItem("drift_cart", JSON.stringify(cart));
}
function getCartItems() {
  return Object.entries(getCart()).flatMap(([key, qty]) => {
    const [id, size] = key.split(":");
    const product = PRODUCTS.find(item => String(item.id) === id);
    if (!product || !Number.isSafeInteger(qty) || qty < 1) return [];
    const validSize = product.sizes?.find(option => String(option) === size);
    return [{ key, product, qty, size: validSize ?? null }];
  });
}
function addToCart(productId, size, qty = 1) {
  const product = PRODUCTS.find(item => String(item.id) === String(productId));
  if (!product?.sizes?.some(option => String(option) === String(size))
    || !Number.isSafeInteger(qty) || qty < 1) return false;

  const cart = getCart();
  const key = `${product.id}:${size}`;
  cart[key] = (cart[key] || 0) + qty;
  saveCart(cart);
  return true;
}
function updateCartQty(key, delta) {
  const item = getCartItems().find(entry => entry.key === key);
  if (!item || (item.size === null && delta > 0)) return;

  const cart = getCart();
  cart[key] = Math.max(0, item.qty + delta);
  if (cart[key] === 0) delete cart[key];
  saveCart(cart);
}
function clearCart() {
  localStorage.setItem("drift_cart", "{}");
}

function getFavorites() {
  return JSON.parse(localStorage.getItem("drift_favorites") || "[]");
}
function toggleFavorite(productId) {
  const favs = getFavorites();
  const id = String(productId);
  const idx = favs.indexOf(id);
  if (idx >= 0) favs.splice(idx, 1);
  else favs.push(id);
  localStorage.setItem("drift_favorites", JSON.stringify(favs));
}
function isFavorite(productId) {
  return getFavorites().includes(String(productId));
}

function formatMXN(amount) {
  return `${amount.toLocaleString("es-MX", { style: "currency", currency: "MXN" })} MXN`;
}
