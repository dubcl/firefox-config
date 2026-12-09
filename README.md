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
Installed from AMO; list them here:
- (pending)
