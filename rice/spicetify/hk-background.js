// Hello Kitty rice: sliders for the Spotify background.
// Profile menu (your picture, top right) -> "Hello Kitty background".
// Saved in Spotify's local storage, applied on every start.
(function hkBackground() {
  if (!window.Spicetify?.Menu || !Spicetify.PopupModal || !Spicetify.LocalStorage) {
    setTimeout(hkBackground, 400);
    return;
  }
  const KEY = "hk-background";
  const DEFAULTS = { picture: 55, panels: 40 };   // matches user.css: --hk-dim 0.45, --hk-panel 0.40

  const load = () => {
    try { return { ...DEFAULTS, ...JSON.parse(Spicetify.LocalStorage.get(KEY) || "{}") }; }
    catch { return { ...DEFAULTS }; }
  };
  const apply = (s) => {
    const root = document.documentElement.style;
    root.setProperty("--hk-dim", (1 - s.picture / 100).toFixed(2));
    root.setProperty("--hk-panel", (s.panels / 100).toFixed(2));
  };

  const slider = (s, key, label, hint) => {
    const wrap = document.createElement("label");
    wrap.style.cssText = "display:grid;gap:6px;";
    const title = document.createElement("span");
    title.style.cssText = "font-weight:700;";
    const small = document.createElement("span");
    small.style.cssText = "opacity:.7;font-size:12px;";
    small.textContent = hint;
    const input = document.createElement("input");
    input.type = "range"; input.min = "0"; input.max = "100"; input.value = String(s[key]);
    input.style.cssText = "accent-color:#FFB5E8;width:100%;";
    const show = () => { title.textContent = `${label}: ${input.value}%`; };
    show();
    input.addEventListener("input", () => {
      s[key] = Number(input.value);
      show(); apply(s);
      Spicetify.LocalStorage.set(KEY, JSON.stringify(s));
    });
    wrap.append(title, input, small);
    return wrap;
  };

  const open = () => {
    const s = load();
    const box = document.createElement("div");
    box.style.cssText = "display:grid;gap:18px;min-width:340px;padding:4px 2px;";
    const reset = document.createElement("button");
    reset.textContent = "Reset";
    reset.style.cssText = "justify-self:start;padding:6px 14px;border-radius:999px;border:0;background:#FFB5E8;color:#2A2333;font-weight:700;cursor:pointer;";
    reset.onclick = () => { Spicetify.LocalStorage.set(KEY, JSON.stringify(DEFAULTS)); apply(DEFAULTS); Spicetify.PopupModal.hide(); };
    box.append(
      slider(s, "picture", "Picture", "How bright the Hello Kitty picture is (0 = hidden)"),
      slider(s, "panels", "Panels", "How solid the areas over it are (0 = fully see-through)"),
      reset
    );
    Spicetify.PopupModal.display({ title: "Hello Kitty background", content: box });
  };

  apply(load());
  new Spicetify.Menu.Item("Hello Kitty background", false, open).register();

  // A button in the top bar (next to the bell) that opens the same sliders.
  const ICON = '<svg viewBox="0 0 16 16" width="16" height="16" fill="currentColor">' +
    '<path d="M8 1.5a6.5 6.5 0 1 0 0 13 6.5 6.5 0 0 0 0-13zM8 13V3a5 5 0 0 1 0 10z"/></svg>';
  const addButton = () => {
    if (!Spicetify.Topbar?.Button) { setTimeout(addButton, 500); return; }
    new Spicetify.Topbar.Button("Background transparency", ICON, open, false, true);
  };
  addButton();
})();
