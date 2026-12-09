// Work-only preferences (corporate Mac). Applied on top of user.js by `./install.sh --work`.
// Not used by the personal/Windows install.

// Microsoft Entra SSO: send device identity to Entra ID (needed for Conditional Access
// on a managed Mac; requires the Microsoft Enterprise SSO plug-in deployed by IT)
user_pref("network.http.microsoft-entra-sso.enabled", true);
