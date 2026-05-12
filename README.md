# personal-config

Public backup of personal tooling: a Cursor Agent skill and Windows AutoHotkey v2 keybinds.

## Layout

| Path | Purpose |
|------|---------|
| `.cursor/skills/pr-to-main-from-chat/` | Copy into a project's `.cursor/skills/` or `~/.cursor/skills/` to use the skill |
| `autohotkey/keybinds.ahk` | CapsLock as Escape; Caps+letter app launcher (mirror of Documents path on Windows) |

## Skill usage

In Cursor, attach or reference the **pr-to-main-from-chat** skill when you want chat work turned into PR(s) to `main` with a CI/lint fix loop.

## AutoHotkey

Requires [AutoHotkey v2](https://www.autohotkey.com/). Run `keybinds.ahk` or include it from your main script. Paths inside the script assume a typical Windows install; adjust `Bitwarden` Run line if your install dir differs.
