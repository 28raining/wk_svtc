(() => {
  const toggle = document.querySelector("[data-mobile-toggle]");
  const drawer = document.querySelector("[data-mobile-nav]");
  if (toggle && drawer) {
    toggle.addEventListener("click", () => {
      const open = drawer.classList.toggle("open");
      toggle.setAttribute("aria-expanded", String(open));
    });
  }

  const current = window.location.pathname.replace(/\/$/, "") || "/";
  document.querySelectorAll(".nav-desktop a[href], .mobile-nav a[href]").forEach((link) => {
    const href = link.getAttribute("href");
    if (!href) return;
    const normalized = href.replace(/\/$/, "") || "/";
    if (normalized === current || (current === "/index.html" && normalized === "/")) {
      link.classList.add("active");
    }
  });
})();
