# Deploying to Hostinger (OJS + Pro v2 Theme)

1. **Install OJS on Hostinger**
   - In Hostinger hPanel, create a MySQL database and user.
   - Upload OJS 3.3 or 3.4 (PHP 8.1/8.2) to `public_html/` and run the OJS installer.

2. **Upload & Activate the Pro v2 Theme**
   - Upload `plugins/themes/probsciProV2/` to `public_html/plugins/themes/probsciProV2/`.
   - In OJS Admin: **Settings → Website → Plugins**, enable **Probecell Science Pro v2 Theme**.
   - Under **Settings → Website → Appearance → Theme**, choose **Probecell Science Pro v2 Theme** and configure `E-ISSN` and `Editorial Office Email` if needed (e.g. if rebranding to PJAPS).

3. **Import All 6 Issues & 31 Papers**
   - Go to **Tools → Import/Export → Native XML Plugin → Import**.
   - Upload `data/ojs-native-import.xml`.
   - Once PDF galleys are ready, attach each paper's PDF under **Submissions → Production → Galleys**.

4. **Create Static / Policy Pages**
   - Enable the **Static Pages** plugin in OJS.
   - Create pages using the exact HTML files in `data/pages/` (`AboutJournal.html`, `Indexed_In.html`, `EditorialBoard.html`, `AuthorsGuidelines.html`, `Downloads.html`, `ChargesDetails.html`, `RepositoryPolicy.html`, `ReviewPolicy.html`, `PublicationEthicsMalpracticePolicy.html`, `ExpressionsofConcernPolicy.html`, `Corrigendum.html`, `News.html`, `ContactUs.html`).
