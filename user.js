// Firefox preferences (applied on every startup).
// Add your user_pref(...) entries here. Do not store secrets.

// Allow loading chrome/userChrome.css and chrome/userContent.css
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);

// UI density: 0 = normal, 1 = compact, 2 = touch
user_pref("browser.uidensity", 1);

// Active theme (Classic themes > Gray)
user_pref("extensions.activeThemeID", "proton-theme@mozilla.org");

// Microsoft Entra SSO: send device identity to Entra ID (needed for Conditional Access
// on a managed Mac; requires the Microsoft Enterprise SSO plug-in deployed by IT)
user_pref("network.http.microsoft-entra-sso.enabled", true);

// Attempt to disable Nova (locked in the app; no effect if Firefox ignores it)
// user_pref("browser.nova.enabled", false);
