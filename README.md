# firefox-profile

Versioned Firefox configuration (profile `i026w4c0.default-release`).

## Usage

Close Firefox first. The profile is auto-detected from `profiles.ini` (default profile), or pass it explicitly.

### macOS / Linux
```sh
./install.sh                      # personal: symlinks user.js, chrome/, containers.json
./install.sh --work               # also applies user-work.js (generates user.js = user.js + user-work.js)
./install.sh /path/to/profile     # explicit profile (or set FIREFOX_PROFILE)
```
Existing files are backed up as `<name>.bak-<timestamp>`. With `--work`, `user.js` is a generated file, so re-run the script after editing `user.js` or `user-work.js`.

### Windows (personal config only)
```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1 [-Profile <profile dir>]
```
Files are copied instead of linked (symlinks need admin rights), so re-run after pulling changes. `user-work.js` is never applied. The Windows script has not been tested.

Find a profile folder in `about:support` -> Profile Folder, or `about:profiles`.

## Contents
- `user.js`: personal preferences (UI density, theme, stylesheet support)
- `user-work.js`: work-only preferences (Microsoft Entra SSO for Conditional Access)
- `chrome/userChrome.css`, `chrome/userContent.css`: UI and web content styles
- `containers.json`: containers
- `install.sh`, `install.ps1`: installers

The CSS targets Firefox 162 (Nova redesign); selectors may need adjusting on other versions.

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
