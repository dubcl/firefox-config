# AGENTS.md

Instructions for AI coding agents working in this repo. Claude Code reads `CLAUDE.md`, which points here.
Background and design decisions live in [context.md](context.md).

## What this repo is
Versioned Firefox configuration (preferences, UI CSS, containers) plus installers that apply it to a profile.
It is configuration only: never profile data.

## Layout
- `user.js`: personal preferences, applied on every Firefox startup.
- `user-work.js`: work-only preferences; merged into `user.js` only by `install.sh --work`.
- `chrome/userChrome.css`, `chrome/userContent.css`: UI and web content styles.
- `containers.json`: Multi-Account Containers definitions (no site rules).
- `install.sh` (macOS/Linux, symlinks) and `install.ps1` (Windows, personal only, copies).

## Rules
- **Language:** everything in the repo (docs, comments, script output, commit messages) is in English.
- **Never commit secrets or profile data:** `logins.json`, `key4.db`, `cookies.sqlite`, `places.sqlite`, `prefs.js`, `sessionstore*`, `storage/`, bookmark exports. `.gitignore` is an allowlist: a new tracked file must be added to it explicitly.
- **Never read those files either**, even if the profile folder is accessible.
- **No personal or employer identifiers** in tracked files (names, emails, company, hostnames, tickets).
- **Do not run `install.sh` / `install.ps1`** unless asked, and never while Firefox is running. They modify the live profile.
- **Do not commit or push** unless asked.
- **Work vs personal:** anything that only makes sense on a managed corporate machine goes in `user-work.js`, never `user.js`.
- Keep `README.md` in sync when adding files, preferences worth documenting, or extensions.

## Verification
- `bash -n install.sh` for syntax. To test an installer, point it at a throwaway profile folder (see `install.sh --help`); stub `pgrep` if Firefox is open.
- `install.ps1` has not been tested; say so when changing it.
- CSS targets Firefox 162 (Nova). Selectors can break on other versions; confirm with the Browser Toolbox, not by assumption.
