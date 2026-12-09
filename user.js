// Firefox preferences (applied on every startup).
// Add your user_pref(...) entries here. Do not store secrets.

// Allow loading chrome/userChrome.css and chrome/userContent.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// UI density: 0 = normal, 1 = compact, 2 = touch
user_pref("browser.uidensity", 1);

// Active theme (Classic themes > Gray)
user_pref("extensions.activeThemeID", "proton-theme@mozilla.org");

// Attempt to disable Nova (locked in the app; no effect if Firefox ignores it)
// user_pref("browser.nova.enabled", false);
