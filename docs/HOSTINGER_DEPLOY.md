# Deploying to Hostinger (OJS + Pro v2 Theme)

1. **Install OJS on Hostinger**
   - In Hostinger hPanel, create a MySQL database and user.
   - Upload OJS 3.3 or 3.4 (PHP 8.1/8.2) to `public_html/` and run the OJS web installer.

2. **Upload & Activate the Pro v2 Theme**
   - Upload `plugins/themes/probsciProV2/` to `public_html/plugins/themes/probsciProV2/`.
   - In OJS Admin: **Settings → Website → Plugins**, enable **Probecell Science Pro v2 Theme**.
   - Under **Settings → Website → Appearance → Theme**, choose **Probecell Science Pro v2 Theme** and configure `E-ISSN` and `Editorial Office Email` if needed (e.g. if rebranding to PJAPS).
   - All templates & editor messages (`Paper_Template.docx`, `Copyright_Transfer_Form.docx`, `AuthorsGuidelines.pdf`, `E_Msg_*.pdf`) are already bundled inside `plugins/themes/probsciProV2/assets/downloads/`.

3. **Import All 6 Issues & 31 Papers (WITH Embedded PDFs)**
   - Go to **Tools → Import/Export → Native XML Plugin → Import**.
   - Import the 6 per-issue XML files in `data/ojs-import-issues/` one by one (`vol_1_1.xml` through `vol_3_2.xml`). Each file is 2–7.5 MB and already embeds the PDF galleys and Paper Code `url_path` (`2026-3-2-10`, etc.).

4. **Seed All 17 Static / Policy Pages**
   - Enable the **Static Pages** plugin in OJS.
   - Either run `php scripts/seed_ojs_static_pages.php` from the OJS root on SSH, or paste the HTML files from `data/pages/` into OJS Static Pages.

5. **Configure SMTP & DOI Plugin**
   - Set Hostinger SMTP credentials in `config.inc.php` so submission/review emails work.
   - Enable the **DOI** plugin with prefix `10.65807`.
