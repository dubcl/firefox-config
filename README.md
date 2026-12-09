# firefox-profile

Versioned Firefox configuration (profile `i026w4c0.default-release`).

## Usage
1. Close Firefox.
2. Run `./install.sh` (backs up existing files and creates symlinks in the profile).
3. Open Firefox.

## Contents
- `user.js`: preferences
- `chrome/userChrome.css`, `chrome/userContent.css`: UI and web content styles
- `containers.json`: containers (optional)

## Never commit
`logins.json`, `key4.db`, `cookies.sqlite`, `places.sqlite`, `prefs.js`, `sessionstore*`, `storage/`.

## Extensions
Installed from AMO; they are not installed by this repo, so install them manually on a new machine.

Active:
- [uBlock Origin](https://addons.mozilla.org/firefox/addon/ublock-origin/)
- [Bitwarden Password Manager](https://addons.mozilla.org/firefox/addon/bitwarden-password-manager/)
- [Facebook Container](https://addons.mozilla.org/firefox/addon/facebook-container/)

Installed but disabled:
- [Greasemonkey](https://addons.mozilla.org/firefox/addon/greasemonkey/)
- [DuckDuckGo Search & Tracker Protection](https://addons.mozilla.org/firefox/addon/duckduckgo-for-firefox/)
- [AdBlock](https://addons.mozilla.org/firefox/addon/adblock-for-firefox/)
