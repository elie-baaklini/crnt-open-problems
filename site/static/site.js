// Progressive enhancement only: the site reads fine without JavaScript.
document.addEventListener("DOMContentLoaded", () => {
  // Maths: $...$ with KaTeX (and \ce{} via mhchem), never inside code.
  if (window.renderMathInElement) {
    window.renderMathInElement(document.body, {
      delimiters: [{ left: "$", right: "$", display: false }],
      ignoredTags: ["script", "noscript", "style", "textarea", "pre", "code"],
      throwOnError: false,
    });
  }

  // Light or dark. The choice is remembered; without one the system setting applies.
  const root = document.documentElement;
  const toggle = document.querySelector(".theme-toggle");
  if (toggle) {
    toggle.addEventListener("click", () => {
      const dark = root.dataset.theme
        ? root.dataset.theme === "dark"
        : window.matchMedia("(prefers-color-scheme: dark)").matches;
      root.dataset.theme = dark ? "light" : "dark";
      try { localStorage.setItem("theme", root.dataset.theme); } catch (_) { /* private mode */ }
    });
  }

  // Agent prompts: turn the relative file into an absolute URL on whatever host serves the site.
  for (const el of document.querySelectorAll("[data-prompt]")) {
    const url = new URL(el.dataset.prompt, window.location.href).href;
    el.textContent = `Read ${url} and follow it.`;
  }

  const copy = async (text, btn) => {
    try {
      await navigator.clipboard.writeText(text);
      const label = btn.textContent;
      btn.textContent = "Copied";
      btn.classList.add("done");
      setTimeout(() => { btn.textContent = label; btn.classList.remove("done"); }, 1500);
    } catch (_) {
      btn.textContent = "Select and copy";
    }
  };
  for (const btn of document.querySelectorAll("[data-copy-prompt]")) {
    btn.addEventListener("click", () => copy(btn.parentElement.querySelector("code").textContent, btn));
  }
  for (const btn of document.querySelectorAll("[data-copy-target]")) {
    btn.addEventListener("click", () => copy(btn.closest("figure").querySelector("pre").textContent, btn));
  }
});
