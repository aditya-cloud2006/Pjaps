# PJAPS / Probecell Science — OJS Website (Pro v2 Theme)

Full-stack **Open Journal Systems (OJS)** journal website built with the **Probecell Science Pro v2** light theme, interactive Three.js particle animations, 3D draggable issue deck, topic/tag filtering, instant `Ctrl+K` article search, and complete journal content.

## Repository Structure

- `plugins/themes/probsciProV2/` — Custom OJS 3.3 / 3.4 theme plugin:
  - `ProbSciProV2ThemePlugin.inc.php`, `index.php`, `version.xml`
  - `styles/probsci-prov2.css` — Exact Pro v2 stylesheet with embedded `Schibsted Grotesk` & `Newsreader` fonts
  - `styles/ojs-overrides.css` — Pro v2 styling for OJS inner pages (Article view, Issue view, Archives, Editorial Board, Guidelines, Policies, Search)
  - `js/probsci-particles.js` — Three.js morphing particle field (`#field`)
  - `js/probsci-ui.js` — Accordion, topic/tag filters, `Ctrl+K` search dialog, citation copy toast, 3D issue deck, cover tilt, scroll reveal
  - `templates/frontend/` — Smarty `.tpl` templates for OJS
- `data/ojs-native-import.xml` — OJS Native XML import containing all **6 issues** (`Vol 1(1)` Mar 2024 – `Vol 3(2)` Sep 2026) and all **31 articles**
- `data/journal_data.json` — Structured JSON of all issues, articles, DOIs, authors, abstracts, and keywords
- `data/pages/` — Exact HTML content of all 16 original pages from `probsci.com` (About, Indexing, Editorial Board, Guidelines, Downloads, APC, Policies, Corrigendum, News, Contact)
- `docker-compose.yml` — Local OJS 3.4 + MariaDB development stack
- `docs/HOSTINGER_DEPLOY.md` — Step-by-step Hostinger deployment guide

## Quick Local Run (Docker)

```bash
docker compose up -d
```

1. Open `http://localhost:8080` and complete the OJS web installer (DB host: `db`, user: `ojs`, password: `ojs_password`, database: `ojs`).
2. Create the journal, then go to **Settings → Website → Plugins → Installed Plugins** and enable **Probecell Science Pro v2 Theme**.
3. Go to **Settings → Website → Appearance → Theme** and select **Probecell Science Pro v2 Theme**.
4. Import all 6 issues and 31 articles via **Tools → Import/Export → Native XML Plugin** using `data/ojs-native-import.xml`.
