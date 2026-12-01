const grid = document.getElementById("product-grid");
const productCardTemplate = document.getElementById("product-card-template");
const favoritesEmptyTemplate = document.getElementById("favorites-empty-template");
const searchInput = document.getElementById("search-input");
const filterInfo = document.getElementById("filter-info");
const menuToggle = document.getElementById("menu-toggle");
const mainNav = document.getElementById("main-nav");
const categoryFilter = document.getElementById("category-filter");
const initialParams = new URLSearchParams(window.location.search);
const initialCategory = initialParams.get("category");
const initialBrand = initialParams.get("brand")?.trim().toLocaleLowerCase("es");
const favoritesSection = Boolean(favoritesEmptyTemplate && initialParams.get("filter") === "favorites");
const sectionBrand = !favoritesSection && categoryFilter && initialBrand && typeof PRODUCTS !== "undefined"
  ? PRODUCTS.find(product => product.brand?.toLocaleLowerCase("es") === initialBrand)?.brand || ""
  : "";
const saleSection = Boolean(categoryFilter && !sectionBrand && initialParams.get("filter") === "sale");
const sectionCategory = !favoritesSection && !sectionBrand && !saleSection && categoryFilter && ["hombre", "mujer"].includes(initialCategory) ? initialCategory : "";
const brandFilter = document.getElementById("brand-filter");
const sizeFilter = document.getElementById("size-filter");
const availabilityFilter = document.getElementById("availability-filter");
const sortSelect = document.getElementById("sort-select");
const arrivalHero = document.querySelector(".arrival-hero");
const catalogCount = document.getElementById("catalog-count");
let productSource = typeof PRODUCTS !== "undefined" && Array.isArray(PRODUCTS) ? PRODUCTS : [];
let activeFilters = { category: "", brand: "", size: "", availability: "", query: "" };

function setActiveNav() {
  if (!mainNav) return;

  const pathname = window.location.pathname.replace(/\/+$/, "") || "/";
  const page = pathname.split("/").pop().toLocaleLowerCase("en");
  const params = new URLSearchParams(window.location.search);
  let activeHref = "index.html";

  if (page === "catalog.html") {
    if (sectionBrand) activeHref = "brands.html";
    else if (saleSection) activeHref = "catalog.html?filter=sale";
    else if (sectionCategory) activeHref = `catalog.html?category=${sectionCategory}`;
    else if (params.get("brand")) activeHref = "brands.html";
    else if (params.get("filter") === "sale") activeHref = "catalog.html?filter=sale";
    else if (params.get("category") === "hombre") activeHref = "catalog.html?category=hombre";
    else if (params.get("category") === "mujer") activeHref = "catalog.html?category=mujer";
    else activeHref = "catalog.html";
  } else if (page === "new-arrivals.html") {
    activeHref = "new-arrivals.html";
  } else if (page === "brands.html") {
    activeHref = "brands.html";
  } else if (page === "product.html") {
    activeHref = "catalog.html";
  }

  const links = mainNav.querySelectorAll("a");
  links.forEach(link => link.removeAttribute("aria-current"));
  const activeLink = favoritesSection
    ? document.getElementById("fav-filter-btn")
    : [...links].find(link => link.getAttribute("href") === activeHref);
  if (activeLink) activeLink.setAttribute("aria-current", "page");
}

function syncCatalogUrl() {
  const params = new URLSearchParams();
  if (activeFilters.category) params.set("category", activeFilters.category);
  if (activeFilters.brand) params.set("brand", activeFilters.brand);
  if (activeFilters.size) params.set("size", activeFilters.size);
  if (favoritesSection) {
    params.set("filter", "favorites");
    if (activeFilters.availability === "sale") params.set("availability", "sale");
  } else if (activeFilters.availability === "sale") {
    params.set("filter", "sale");
  }
  if (activeFilters.query) params.set("q", activeFilters.query);

  const query = params.toString();
  const nextUrl = `${window.location.pathname}${query ? `?${query}` : ""}${window.location.hash}`;
  const currentUrl = `${window.location.pathname}${window.location.search}${window.location.hash}`;
  if (nextUrl !== currentUrl) window.history.replaceState(window.history.state, "", nextUrl);
  setActiveNav();
}

function closeMenu({ restoreFocus = false } = {}) {
  if (!menuToggle || !mainNav) return;
  menuToggle.setAttribute("aria-expanded", "false");
  mainNav.classList.remove("is-open");
  if (restoreFocus) menuToggle.focus();
}

if (menuToggle && mainNav) {
  menuToggle.addEventListener("click", () => {
    const isOpen = menuToggle.getAttribute("aria-expanded") === "true";
    menuToggle.setAttribute("aria-expanded", String(!isOpen));
    mainNav.classList.toggle("is-open", !isOpen);
  });

  mainNav.addEventListener("click", e => {
    if (e.target.closest("a")) closeMenu();
  });

  document.addEventListener("click", e => {
    if (!mainNav.contains(e.target) && !menuToggle.contains(e.target)) closeMenu();
  });

  document.addEventListener("keydown", e => {
    if (e.key === "Escape" && menuToggle.getAttribute("aria-expanded") === "true") {
      closeMenu({ restoreFocus: true });
    }
  });
}

function renderProducts(list, hasSavedProducts = false) {
  if (!grid) return;
  grid.replaceChildren();
  if (list.length === 0) {
    if (favoritesSection) {
      const emptyState = favoritesEmptyTemplate.content.firstElementChild.cloneNode(true);
      if (hasSavedProducts) {
        emptyState.querySelector("h2").textContent = "Ajusta los filtros para ver tus favoritos";
        emptyState.querySelector("p").textContent = "Usa «Limpiar búsqueda y filtros» para volver a ver todos tus pares guardados.";
        emptyState.querySelector("a").hidden = true;
      }
      grid.appendChild(emptyState);
      return;
    }
    const emptyState = document.createElement("div");
    emptyState.className = "catalog-empty";
    const heading = document.createElement("h2");
    const message = document.createElement("p");

    if (arrivalHero) {
      heading.textContent = "Por ahora no hay novedades";
      message.textContent = "Explora el catálogo para ver los pares disponibles.";
    } else {
      heading.textContent = "No encontramos sneakers";
      message.textContent = activeFilters.query
        ? `No encontramos pares para “${activeFilters.query}”. Prueba con otra búsqueda o limpia los filtros.`
        : "Prueba con otros filtros para encontrar más pares.";
    }
    emptyState.append(heading, message);
    grid.appendChild(emptyState);
    return;
  }

  list.forEach(p => {
    const card = productCardTemplate.content.firstElementChild.cloneNode(true);
    const favorite = isFavorite(p.id);

    card.querySelector(".card-link").href = `product.html?id=${encodeURIComponent(p.id)}`;
    const image = card.querySelector(".card-swatch");
    image.src = p.image;
    image.alt = p.name;
    const saleBadge = card.querySelector(".sale-badge");
    if (!p.onSale) saleBadge.remove();
    const hasDiscount = p.onSale && Number.isFinite(p.price) && p.price >= 0
      && Number.isFinite(p.originalPrice) && p.originalPrice > p.price;
    if (hasDiscount) {
      const discount = Math.floor((p.originalPrice - p.price) * 100 / p.originalPrice);
      if (discount > 0) saleBadge.textContent = `−${discount} %`;
    }

    card.querySelector(".brand-tag").textContent = p.brand;
    card.querySelector("h4").textContent = p.name;
    card.querySelector(".price").textContent = formatMXN(p.price);
    const originalPrice = card.querySelector(".original-price");
    if (hasDiscount) {
      originalPrice.textContent = formatMXN(p.originalPrice);
    } else {
      originalPrice.previousSibling.remove();
      originalPrice.remove();
    }

    const favoriteButton = card.querySelector(".fav-btn");
    favoriteButton.dataset.id = p.id;
    favoriteButton.setAttribute("aria-label", `${favorite ? "Quitar de favoritos" : "Añadir a favoritos"}: ${p.name}`);
    favoriteButton.setAttribute("aria-pressed", String(favorite));
    favoriteButton.textContent = favorite ? "♥" : "♡";
    card.querySelector(".add-btn").href = card.querySelector(".card-link").href;
    grid.appendChild(card);
  });
}

function sortProducts(list, mode) {
  const sorted = [...list];
  if (mode === "newest") sorted.sort((a, b) => Number(b.id) - Number(a.id));
  if (mode === "name-asc") sorted.sort((a, b) => a.name.localeCompare(b.name, "es"));
  if (mode === "price-asc") sorted.sort((a, b) => a.price - b.price);
  if (mode === "price-desc") sorted.sort((a, b) => b.price - a.price);
  return sorted;
}

function renderArrivalFeature(product) {
  arrivalHero.classList.toggle("hidden", !product);
  if (!product) return;

  const mainImage = arrivalHero.querySelector(".arrival-hero-main");
  mainImage.src = product.image;
  mainImage.alt = product.name;

  const detailImage = arrivalHero.querySelector(".arrival-hero-detail");
  const detail = product.images?.find(image => image !== product.image);
  detailImage.classList.toggle("hidden", !detail);
  arrivalHero.classList.toggle("has-detail", Boolean(detail));
  if (detail) {
    detailImage.src = detail;
    detailImage.alt = `Otra vista de ${product.name}`;
  }

  arrivalHero.querySelector("#arrival-feature-name").textContent = product.name;
  arrivalHero.querySelector("#arrival-feature-description").textContent = product.description || "";
  const priceRow = arrivalHero.querySelector("#arrival-feature-price");
  priceRow.querySelector(".price").textContent = formatMXN(product.price);
  const originalPrice = priceRow.querySelector(".original-price");
  const hasOriginalPrice = Boolean(product.onSale && product.originalPrice);
  originalPrice.textContent = hasOriginalPrice ? formatMXN(product.originalPrice) : "";
  originalPrice.classList.toggle("hidden", !hasOriginalPrice);
  arrivalHero.querySelector(".arrival-cta").href = `product.html?id=${encodeURIComponent(product.id)}`;
}

function renderArrivals() {
  const arrivals = productSource.filter(product => product.isNewArrival === true);
  const featured = arrivals.find(product => product.featuredArrival === true) ?? arrivals[0];
  const recent = arrivals.filter(product => product !== featured).slice(0, 6);
  const onlyFeatured = Boolean(featured) && recent.length === 0;
  renderArrivalFeature(featured);
  grid.previousElementSibling.classList.toggle("hidden", onlyFeatured);
  grid.classList.toggle("hidden", onlyFeatured);
  renderProducts(recent);
}

function updateCatalog() {
  if (!grid) return;
  if (arrivalHero) {
    renderArrivals();
    return;
  }
  const query = activeFilters.query.toLocaleLowerCase("es");
  const favoriteIds = favoritesSection ? new Set(getFavorites()) : null;
  const availableProducts = favoriteIds
    ? productSource.filter(product => favoriteIds.has(String(product.id)))
    : productSource;
  const list = availableProducts.filter(product => {
    const matchesQuery = !query || [product.name, product.brand, product.category]
      .filter(Boolean).some(value => String(value).toLocaleLowerCase("es").includes(query));
    const matchesCategory = !activeFilters.category || product.category === activeFilters.category;
    const matchesBrand = !activeFilters.brand || product.brand?.toLocaleLowerCase("es") === activeFilters.brand.toLocaleLowerCase("es");
    const matchesAvailability = !activeFilters.availability || Boolean(product.onSale);
    const matchesSize = !activeFilters.size || (Array.isArray(product.sizes) && product.sizes.some(size => String(size) === activeFilters.size));
    return matchesQuery && matchesCategory && matchesBrand && matchesAvailability && matchesSize;
  });

  const sortedProducts = sortProducts(list, sortSelect?.value || "featured");
  const hasFilters = Boolean((activeFilters.category && !sectionCategory) || (!sectionBrand && activeFilters.brand) || activeFilters.size || (!saleSection && activeFilters.availability) || activeFilters.query);
  renderProducts(sortedProducts, availableProducts.length > 0);
  if (catalogCount) {
    const itemLabel = favoritesSection ? "favorito" : "producto";
    catalogCount.textContent = `${sortedProducts.length} ${itemLabel}${sortedProducts.length === 1 ? "" : "s"}`;
  }
  syncCatalogUrl();

  if (filterInfo) {
    filterInfo.classList.toggle("hidden", !hasFilters);
    filterInfo.textContent = hasFilters ? "Limpiar búsqueda y filtros" : "";
  }
}

function applyFilter(type, value) {
  if (type === "all") {
    activeFilters = { category: sectionCategory, brand: sectionBrand, size: "", availability: saleSection ? "sale" : "", query: "" };
    if (categoryFilter) categoryFilter.value = sectionCategory;
    if (brandFilter) brandFilter.value = "";
    if (sizeFilter) sizeFilter.value = "";
    if (availabilityFilter) availabilityFilter.value = activeFilters.availability;
    if (saleSection && sortSelect) sortSelect.value = "featured";
    if (searchInput) searchInput.value = "";
  } else if (type === "category" && !sectionCategory) {
    activeFilters.category = value || "";
    if (categoryFilter) categoryFilter.value = activeFilters.category;
  } else if (type === "brand" && !sectionBrand) {
    activeFilters.brand = value || "";
    if (brandFilter) brandFilter.value = activeFilters.brand;
  } else if (type === "sale") {
    activeFilters.availability = "sale";
    if (availabilityFilter) availabilityFilter.value = "sale";
  }
  updateCatalog();
}

function populateBrands() {
  if (!brandFilter || sectionBrand) return;
  while (brandFilter.options.length > 1) brandFilter.remove(1);
  const sectionProducts = productSource.filter(product =>
    (!sectionCategory || product.category === sectionCategory) && (!saleSection || product.onSale));
  const brands = [...new Set(sectionProducts.map(product => product.brand).filter(Boolean))]
    .sort((a, b) => a.localeCompare(b, "es"));
  brands.forEach(brand => {
    const option = document.createElement("option");
    option.value = brand;
    option.textContent = brand;
    brandFilter.appendChild(option);
  });
  const selectedBrand = activeFilters.brand.toLocaleLowerCase("es");
  activeFilters.brand = brands.find(brand => brand.toLocaleLowerCase("es") === selectedBrand) ?? "";
  brandFilter.value = activeFilters.brand;
}

function populateSizes() {
  if (!sizeFilter) return;
  while (sizeFilter.options.length > 1) sizeFilter.remove(1);
  const sizes = new Set();
  for (const product of productSource) {
    if (sectionCategory && product.category !== sectionCategory) continue;
    if (sectionBrand && product.brand !== sectionBrand) continue;
    if (saleSection && !product.onSale) continue;
    if (!Array.isArray(product.sizes)) continue;
    product.sizes.forEach(size => sizes.add(String(size)));
  }
  [...sizes].sort((a, b) => a.localeCompare(b, "es", { numeric: true })).forEach(size => {
    const option = document.createElement("option");
    option.value = size;
    option.textContent = `${size} MX`;
    sizeFilter.appendChild(option);
  });
  if (!sizes.has(activeFilters.size)) activeFilters.size = "";
  sizeFilter.value = activeFilters.size;
}

function populateBrandDirectory() {
  const directory = document.getElementById("brand-directory");
  if (!directory) return;
  directory.replaceChildren();
  const brands = [...new Set(productSource.map(product => product.brand).filter(Boolean))]
    .sort((a, b) => a.localeCompare(b, "es"));
  brands.forEach(brand => {
    const link = document.createElement("a");
    link.href = `catalog.html?brand=${encodeURIComponent(brand)}`;
    link.textContent = brand;
    directory.appendChild(link);
  });
}

const homeHero = document.getElementById("home-hero");
if (homeHero) {
  const heroSlides = [...homeHero.querySelectorAll("[data-hero-slide]")];
  const heroIndicators = [...homeHero.querySelectorAll("[data-hero-to]")];
  const heroStatus = document.getElementById("home-hero-status");
  let activeHero = 0;
  let autoplayTimer = null;
  const autoplayDelay = 6000;
  const reducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  function showHero(index) {
    activeHero = (index + heroSlides.length) % heroSlides.length;
    heroSlides.forEach((slide, slideIndex) => {
      const isActive = slideIndex === activeHero;
      slide.hidden = !isActive;
      slide.classList.toggle("is-active", isActive);
      slide.setAttribute("aria-hidden", String(!isActive));
    });
    heroIndicators.forEach((indicator, indicatorIndex) => {
      if (indicatorIndex === activeHero) indicator.setAttribute("aria-current", "true");
      else indicator.removeAttribute("aria-current");
    });
    if (heroStatus) heroStatus.textContent = `${activeHero + 1} / ${heroSlides.length}`;
  }

  function stopAutoplay() {
    window.clearTimeout(autoplayTimer);
    autoplayTimer = null;
  }

  function startAutoplay() {
    stopAutoplay();
    if (reducedMotion || document.hidden || homeHero.matches(":hover") || homeHero.contains(document.activeElement)) return;
    autoplayTimer = window.setTimeout(() => {
      showHero(activeHero + 1);
      startAutoplay();
    }, autoplayDelay);
  }

  function moveHero(index) {
    showHero(index);
    startAutoplay();
  }

  heroIndicators.forEach(indicator => indicator.addEventListener("click", () => moveHero(Number(indicator.dataset.heroTo))));
  homeHero.querySelector("[data-hero-prev]")?.addEventListener("click", () => moveHero(activeHero - 1));
  homeHero.querySelector("[data-hero-next]")?.addEventListener("click", () => moveHero(activeHero + 1));
  homeHero.addEventListener("mouseenter", stopAutoplay);
  homeHero.addEventListener("mouseleave", startAutoplay);
  homeHero.addEventListener("focusin", stopAutoplay);
  homeHero.addEventListener("focusout", event => {
    if (!homeHero.contains(event.relatedTarget)) startAutoplay();
  });
  document.addEventListener("visibilitychange", () => document.hidden ? stopAutoplay() : startAutoplay());
  homeHero.addEventListener("keydown", event => {
    if (event.key === "ArrowLeft") {
      event.preventDefault();
      moveHero(activeHero - 1);
    }
    if (event.key === "ArrowRight") {
      event.preventDefault();
      moveHero(activeHero + 1);
    }
  });
  showHero(0);
  startAutoplay();
}

const homeSaleCarousel = document.getElementById("home-sale-carousel");
if (homeSaleCarousel) {
  const saleSlides = [...homeSaleCarousel.querySelectorAll("[data-sale-slide]")];
  const saleIndicators = [...homeSaleCarousel.querySelectorAll("[data-sale-to]")];
  const saleStatus = document.getElementById("home-sale-status");
  let activeSale = 0;
  let saleTimer = null;
  const saleReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)").matches;

  function showSale(index) {
    activeSale = (index + saleSlides.length) % saleSlides.length;
    saleSlides.forEach((slide, slideIndex) => {
      const isActive = slideIndex === activeSale;
      slide.hidden = !isActive;
      slide.classList.toggle("is-active", isActive);
      slide.setAttribute("aria-hidden", String(!isActive));
    });
    saleIndicators.forEach((indicator, indicatorIndex) => {
      if (indicatorIndex === activeSale) indicator.setAttribute("aria-current", "true");
      else indicator.removeAttribute("aria-current");
    });
    if (saleStatus) saleStatus.textContent = `${activeSale + 1} / ${saleSlides.length}`;
  }

  function stopSaleAutoplay() {
    window.clearTimeout(saleTimer);
    saleTimer = null;
  }

  function startSaleAutoplay() {
    stopSaleAutoplay();
    if (saleReducedMotion || document.hidden || homeSaleCarousel.matches(":hover") || homeSaleCarousel.contains(document.activeElement)) return;
    saleTimer = window.setTimeout(() => {
      showSale(activeSale + 1);
      startSaleAutoplay();
    }, 5000);
  }

  function moveSale(index) {
    showSale(index);
    startSaleAutoplay();
  }

  saleIndicators.forEach(indicator => indicator.addEventListener("click", () => moveSale(Number(indicator.dataset.saleTo))));
  homeSaleCarousel.querySelector("[data-sale-prev]")?.addEventListener("click", () => moveSale(activeSale - 1));
  homeSaleCarousel.querySelector("[data-sale-next]")?.addEventListener("click", () => moveSale(activeSale + 1));
  homeSaleCarousel.addEventListener("mouseenter", stopSaleAutoplay);
  homeSaleCarousel.addEventListener("mouseleave", startSaleAutoplay);
  homeSaleCarousel.addEventListener("focusin", stopSaleAutoplay);
  homeSaleCarousel.addEventListener("focusout", event => {
    if (!homeSaleCarousel.contains(event.relatedTarget)) startSaleAutoplay();
  });
  homeSaleCarousel.addEventListener("keydown", event => {
    if (event.key === "ArrowLeft") {
      event.preventDefault();
      moveSale(activeSale - 1);
    }
    if (event.key === "ArrowRight") {
      event.preventDefault();
      moveSale(activeSale + 1);
    }
  });
  document.addEventListener("visibilitychange", () => document.hidden ? stopSaleAutoplay() : startSaleAutoplay());
  showSale(0);
  startSaleAutoplay();
}

function setCatalogProducts(products) {
  if (!Array.isArray(products)) return;
  productSource = products;
  populateBrands();
  populateSizes();
  populateBrandDirectory();
  updateCatalog();
}

window.setCatalogProducts = setCatalogProducts;

document.querySelectorAll('[data-filter-type]').forEach(el => {
  el.addEventListener("click", e => {
    if (el.matches("a[href]") && el.getAttribute("href") !== "#colecciones") return;
    e.preventDefault();
    applyFilter(el.dataset.filterType, el.dataset.filterValue);
  });
});

if (filterInfo) filterInfo.addEventListener("click", () => applyFilter("all"));
if (searchInput && !arrivalHero) searchInput.addEventListener("input", () => {
  activeFilters.query = searchInput.value.trim();
  updateCatalog();
});
if (categoryFilter && !sectionCategory) categoryFilter.addEventListener("change", () => {
  activeFilters.category = categoryFilter.value;
  updateCatalog();
});
if (brandFilter && !sectionBrand) brandFilter.addEventListener("change", () => {
  activeFilters.brand = brandFilter.value;
  updateCatalog();
});
if (sizeFilter) sizeFilter.addEventListener("change", () => {
  activeFilters.size = sizeFilter.value;
  updateCatalog();
});
if (availabilityFilter) availabilityFilter.addEventListener("change", () => {
  activeFilters.availability = availabilityFilter.value;
  updateCatalog();
});
if (sortSelect) sortSelect.addEventListener("change", updateCatalog);

if (favoritesSection) {
  document.getElementById("catalog-title").textContent = "Favoritos";
  document.querySelector(".catalog-intro-description").hidden = true;
  document.title = "Favoritos - DRIFT Sneakers";
  searchInput?.form?.addEventListener("submit", event => event.preventDefault());
} else if (sectionBrand) {
  const title = document.getElementById("catalog-title");
  title.textContent = sectionBrand.toLocaleUpperCase("es");
  document.title = `${title.textContent} - DRIFT Sneakers`;
  brandFilter.closest(".filter-control").classList.add("hidden");
  brandFilter.disabled = true;
  document.body.classList.add("catalog-brand-page");
  searchInput?.form?.addEventListener("submit", event => event.preventDefault());
} else if (saleSection) {
  const title = document.getElementById("catalog-title");
  title.textContent = "Ofertas";
  document.title = "Ofertas - DRIFT Sneakers";
  document.body.classList.add("catalog-category-page", "catalog-sale-page");
  availabilityFilter.closest(".filter-control").classList.add("hidden");
  availabilityFilter.disabled = true;
  searchInput?.form?.addEventListener("submit", event => event.preventDefault());
  const media = document.querySelector(".catalog-category-media");
  const photo = media.querySelector(".catalog-category-photo");
  const label = document.querySelector(".catalog-banner-label");
  label.textContent = "Rebajas";
  label.hidden = false;
  photo.width = 1024;
  photo.height = 1024;
  photo.src = "images/drift-ofertas-adidas-samba.jpg";
  photo.alt = "Tenis Adidas Samba OG en tonos arena y crema";
  media.hidden = false;
} else if (sectionCategory) {
  const isMensSection = sectionCategory === "hombre";
  const title = document.getElementById("catalog-title");
  const cover = title.closest(".catalog-intro");
  const media = cover.querySelector(".catalog-category-media");
  const photo = media.querySelector(".catalog-category-photo");
  const label = cover.querySelector(".catalog-banner-label");
  label.textContent = isMensSection ? "Hombre" : "Mujer";
  label.hidden = false;
  photo.width = 1448;
  photo.height = 1086;
  title.textContent = isMensSection ? "La calle es tuya" : "Marca tu paso";
  cover.dataset.category = sectionCategory;
  photo.src = isMensSection ? "images/drift-brand-vans.webp" : "images/drift-brand-asics.webp";
  photo.alt = isMensSection ? "Un joven con tenis Vans negros en un parque de skate" : "Una joven corre con tenis ASICS plateados en un parque urbano";
  media.hidden = false;
  document.title = `${title.textContent} - DRIFT Sneakers`;
  categoryFilter.closest(".filter-control").classList.add("hidden");
  categoryFilter.disabled = true;
  document.body.classList.add("catalog-category-page");
  searchInput?.form?.addEventListener("submit", event => event.preventDefault());
}

setActiveNav();
activeFilters.category = initialParams.get("category") || "";
activeFilters.brand = sectionBrand || initialParams.get("brand") || "";
if (sizeFilter) activeFilters.size = initialParams.get("size") || "";
activeFilters.query = initialParams.get("q") || "";
if (initialParams.get("filter") === "sale" || (favoritesSection && initialParams.get("availability") === "sale")) {
  activeFilters.availability = "sale";
}
if (searchInput && !arrivalHero) searchInput.value = activeFilters.query;
if (categoryFilter) categoryFilter.value = activeFilters.category;
if (availabilityFilter) availabilityFilter.value = activeFilters.availability;
populateBrands();
populateSizes();
populateBrandDirectory();
updateCatalog();

if (grid) grid.addEventListener("click", e => {
  const favBtn = e.target.closest(".fav-btn");
  if (favBtn) {
    toggleFavorite(favBtn.dataset.id);
    updateCatalog();
  }
});
