# Context

Why the repo looks the way it does. Read this before changing preferences or CSS.

## Origin
Brave was blocked from corporate sign-in on a managed Mac, so the browser moved to Firefox. The config here recreates the preferred UI (compact, square-ish corners) and keeps it reproducible.

## Decisions and findings
- **Nova redesign (Firefox 162):** the rounded UI cannot be switched off. `browser.nova.enabled` is locked in the app, and a `user.js` override has no effect. Corners are flattened with `userChrome.css` instead, which needs `toolkit.legacyUserProfileCustomizations.stylesheets = true`.
- **Radius:** tabs, address bar and toolbar buttons use 8px (measured from a reference screenshot). Panels, menus and the toolbars themselves stay at 0.
- **Density:** `browser.uidensity` (0 normal, 1 compact, 2 touch); set to 1.
- **Theme:** `extensions.activeThemeID = proton-theme@mozilla.org` (Classic themes > Gray). Built-in themes can be pinned by ID; AMO themes cannot be installed by this repo.
- **Entra SSO (work only):** on a managed Mac, Conditional Access blocked Firefox with error 530001 and "Device state: Unregistered" while Safari worked. Setting `network.http.microsoft-entra-sso.enabled = true` fixed it. It needs the Microsoft Enterprise SSO plug-in deployed by IT, hence it lives in `user-work.js`.
- **Installers:** `install.sh` symlinks (so edits apply immediately) and auto-detects the default profile from `profiles.ini`. `--work` generates `user.js` as `user.js + user-work.js` (Firefox reads one file only), so it must be re-run after edits. `install.ps1` copies, because Windows symlinks need admin rights.
- **Allowlist `.gitignore`:** the profile folder is full of sensitive files, so only named files are tracked.

## Not managed by this repo
- **Bookmarks, history, passwords, open tabs:** Firefox Sync.
- **Extensions:** installed manually from AMO (listed in the README).
- **Container site rules** ("always open this site in container X"): stored inside the Multi-Account Containers extension, not in `containers.json`.

## Environment notes
- On macOS, TCC blocks reading `~/Library/Application Support/Firefox/Profiles/...` from an editor-launched process unless that app has Full Disk Access. Prefer asking the user for a single value over widening permissions.
- Firefox rewrites `containers.json` when containers change; with the symlink installed, those edits show up as repo diffs.
- GitHub repos here use SHA-1. A repo created as SHA-256 rejects pushes from a SHA-1 clone.
