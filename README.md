# CA Vault — Daily Current Affairs Database & Revision Desk

- **Live App:** https://akshitt.github.io/ca-vault/
- **Public JSON Database:** https://akshitt.github.io/ca-vault/data.json

## Highlights & Cloze Blur
- Select text anywhere inside a story — including **card headings**, Why It Matters, Prelims Pointers, Mains Angles, Exam Traps, or Quick Notes — and click **+ Highlight** (or press `A`).
- Toggle **Cloze Blur** (`B`) to hide highlighted phrases for active recall; click a blurred phrase to reveal it.

## Direct GitHub Auto-Push (`data.json`)
1. Open **JSON Database & Sync** in the live app and expand the **GitHub Auto-Push (data.json)** section.
2. Create a GitHub **Fine-Grained Personal Access Token** scoped to `akshitt/ca-vault` with **Contents: Read and write** permission, paste it into the token box, and click **Save & Connect** (stored only in your browser's `localStorage`).
3. Whenever you paste/import JSON or save/edit stories, CA Vault automatically force-pushes the updated `data.json` straight to `main` (and debounces highlight/note/revision updates in the background). You can also trigger **Force Push to GitHub Now** anytime.
