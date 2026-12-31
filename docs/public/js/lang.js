function updateLanguageUI(lang) {
  const isEnglish = lang === "en";
  document.documentElement.setAttribute("data-lang", isEnglish ? "en" : "ko");
  document.querySelectorAll(".lang-ko").forEach((el) => {
    el.style.display = isEnglish ? "none" : "block";
  });
  document.querySelectorAll(".lang-en").forEach((el) => {
    el.style.display = isEnglish ? "block" : "none";
  });

  const searchInput = document.getElementById("search-input");
  if (searchInput) {
    searchInput.placeholder = isEnglish ? "Search" : "검색";
  }

  const titleEl = document.querySelector("title[data-title-en]");
  if (titleEl) {
    document.title = isEnglish ? titleEl.dataset.titleEn : titleEl.dataset.titleKo;
  }

  const toggle = document.getElementById("lang-toggle");
  if (toggle) {
    toggle.checked = !isEnglish;
  }
}

// MathJax scale per language (must match the initial value in _includes/head.html)
function mathScaleFor(lang) {
  return lang === "en" ? 1.0 : 0.9;
}

// Re-typeset math at the new language's scale without reloading the page
// (used on pages like the home page, where the toggle doesn't navigate).
function updateMathScale(lang) {
  const scale = mathScaleFor(lang);
  const mj = window.MathJax;
  if (!mj) return;

  // MathJax hasn't loaded yet: just change the config it will start with
  if (!mj.startup || !mj.startup.output) {
    if (mj.svg) mj.svg.scale = scale;
    return;
  }

  const output = mj.startup.output;
  if (output.options.scale === scale) return;
  output.options.scale = scale;

  const STATE = mj._ && mj._.core && mj._.core.MathItem && mj._.core.MathItem.STATE;
  mj.startup.promise = mj.startup.promise.then(() => {
    // Re-measure from METRICS too: the surrounding font changed with the language,
    // and posts that were hidden when first typeset get measured properly.
    mj.startup.document.rerender(STATE ? STATE.METRICS : undefined);
  });
}

function maybeRedirectOnLang(lang) {
  const currentPath = window.location.pathname;
  const postPattern = /^\/(\d{4}\/\d{2}\/\d{2}\/[^\/]+)(\/en)?\/?$/;
  const match = currentPath.match(postPattern);

  console.log("🔍 currentPath:", currentPath);
  console.log("🧪 match result:", match);

  if (match) {
    const baseSlug = match[1]; // e.g., "2025/06/18/bell-rocket"
    const isEnglishPath = !!match[2];

    const basePath = `/${baseSlug}`;

    if (lang === "ko" && isEnglishPath) {
      console.log("🇰🇷 Redirecting to KO version:", basePath);
      window.location.replace(basePath + window.location.search);
      return true;
    } else if (lang === "en" && !isEnglishPath) {
      const enPath = basePath + "/en";
      console.log("🇺🇸 Redirecting to EN version:", enPath);
      window.location.replace(enPath + window.location.search);
      return true;
    }
  }
  return false;
}

function waitForToggleAndInit() {
  const toggle = document.getElementById("lang-toggle");
  if (toggle) {
    const savedLang = window.getPreferredLang ? window.getPreferredLang() : (localStorage.getItem("lang") || "en");
    updateLanguageUI(savedLang);
    maybeRedirectOnLang(savedLang);

    toggle.addEventListener("change", () => {
      const newLang = toggle.checked ? "ko" : "en";
      localStorage.setItem("lang", newLang);
      updateLanguageUI(newLang);
      // Pages that switch to another URL get the right scale on load
      if (!maybeRedirectOnLang(newLang)) {
        updateMathScale(newLang);
      }
    });
  } else {
    requestAnimationFrame(waitForToggleAndInit);
  }
}

document.addEventListener("DOMContentLoaded", () => {
  waitForToggleAndInit();
});
