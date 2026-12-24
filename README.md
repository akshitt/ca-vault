# CA Vault — Mains Value-Addition Desk (Cloud-Only)

Single-file UPSC/UPPSC Mains current-affairs vault and revision desk (vanilla HTML/CSS/JS, CA Vault Editorial UI) hosted on GitHub Pages at `https://akshitt.github.io/ca-vault/` with GitHub Contents API sync to `akshitt/ca-vault` (`main/data.json`).

## File Map
- `index.html` (~160 KB, ~3.7K lines): entire app (CSS tokens, 5-hub taxonomy `GS-1..4` + `UP`, spatial spoke UI, add/edit/recall/sync modals, GitHub sync engine). **Do not `read_file` in full** — inspect line ranges or patch via Python script.
- `data.json` (~13 KB, 13 v2 entries): live cloud database read via cache-busted `raw.githubusercontent.com` / GitHub API and committed back via browser PAT.
- `Launch_CA_Vault.vbs` + `ca-vault.ico`: silent Windows launcher opening `https://akshitt.github.io/ca-vault/` in a dedicated Chrome `--app` window (Start Menu shortcut: `%APPDATA%\Microsoft\Windows\Start Menu\Programs\CA Vault.lnk`). No local server required.
- `.gitignore`: ignores `.app-profile/`, `whisper-runtime/`, `__pycache__/`, `*.pyc`, `*.tmp`, and legacy single-file HTML export.
- `ca_vault_app.pyw`: legacy local-server/offline-Whisper helper kept locally only; unused in cloud-only mode.

## Data Schema & Browser State
- **`data.json` (v2):**
  `{ version: 2, app: "CA Vault (Mains Value-Addition)", exportedAt: ISO, deletedIds: { [id]: ISO }, entries: [ ... ] }`
- **Entry keys:**
  `schemaVersion` (2), `id`, `date` (`YYYY-MM-DD`), `anchor`, `type` (`data|case|committee|example|event`), `slots` (`string[]`), `bullets` (`string[]`), `nuance`, `gsPapers` (`GS1..GS4|UP`), `syllabusTags` (`string[]`), `source`, `highlights` (`(string | { text, color: "green"|"red" })[]` — plain strings render yellow), `customNotes`, `starred` (`bool`), `usedCount` (`int`), `masteredUntil` (`epochMs`), `updatedAt` (`ISO`).
- **`localStorage` keys:**
  - `ca_vault_mains_v2` (primary offline cache; falls back to legacy `ca_vault_db_v1`)
  - `ca_vault_prefs_v2` (`theme`, `clozeBlur`, `lastUsedType`)
  - `ca_vault_gh_sync_v1` (`{ owner, repo, branch, path, token, autoPush }` — Fine-Grained PAT with **Contents: Read & write** on `akshitt/ca-vault`, stored only in this browser)
  - `ca_vault_sync_meta_v2` (`lastSyncedAt`, `lastSyncedSig`, `dirtyLocal`)

## Run, Verify & Deploy
- **Cloud app:** open `https://akshitt.github.io/ca-vault/` (or launch **CA Vault** from Windows Start Menu).
- **Syntax check `<script>` (Windows PowerShell 5.1):**
  ```powershell
  @'
  import re, pathlib
  html = pathlib.Path('index.html').read_text(encoding='utf-8')
  pathlib.Path('check.js').write_text('\n'.join(re.findall(r'<script[^>]*>([\s\S]*?)</script>', html)), encoding='utf-8')
  '@ | python -
  node --check check.js; Remove-Item check.js
  ```
- **Deploy:** `git push origin main` to `https://github.com/akshitt/ca-vault` (GitHub Pages auto-builds `main`). Verify build: `gh api repos/akshitt/ca-vault/pages/builds/latest`.

## Edit Recipes & Gotchas
- **Cloud-only localhost guard:** `index.html` only probes `/api/sync-status` when `IS_LOCALHOST` (`127.0.0.1` / `localhost`) — zero 404 noise on `github.io`.
- **Conflict-free merge (`mergePayloads`):** merges local + remote by `id` using `updatedAt` timestamps and `deletedIds` tombstones (180-day retention). Equal `updatedAt` merges `highlights` via `uniq`. Every mutation must call `touchEntry(e)` (or set `state.deletedIds[id]`) before `persist(...)`.
- **Sync & warning UI:** `#syncNavPill` (topbar) + `#btnOpenSyncModal` (gear menu) open `#syncModalBackdrop`. Edits without a PAT trigger a prominent **Local only · Unsynced** warning pill (`dirtyLocal: true`) so local-only browser edits are never mistaken for GitHub backups. Pushes debounce (`700ms`/`1800ms`), skip no-op commits via `contentSignature`, and retry HTTP `409` conflicts up to 2×.
- **UI invariants:** match existing CSS tokens (`--surface-card`, `--surface-muted`, `--border-subtle`, `--text-primary`, `--t-example-*`, `--t-committee-*`). Never add keyboard shortcut labels to new UI elements. Keep `ca_vault_gh_sync_v1` key name unchanged so existing browser PATs remain connected.
- **Windows shell:** `python` is 3.9 (`py -3.11` available); use `@' ... '@ | python -` instead of inline quoted `-c`, and `;` instead of `&&` in PS 5.1.

## PWA Setup (Online-Only)
- `manifest.webmanifest`, `sw.js`, `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`, `apple-touch-icon.png`, and `screenshots/{wide,narrow}.png` enable mobile + desktop standalone install with Chrome Richer Install UI (`orientation: "any"`, `id: "/ca-vault/"`, shortcuts `#add`).
- `sw.js` is strictly **network-only** (zero CacheStorage data on device), purges any legacy caches on `activate`, and powers the subtle Settings → **Install App** button, iOS Add-to-Home-Screen modal, and **Update ready → Reload** toast.
