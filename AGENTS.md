# Repository Guidelines

## Purpose and scope

PRAISE is a research group led by [Dr. Subhajit Roy](https://www.iitk.ac.in/dr-subhajit-roy) in Computer Science and Engineering at IIT Kanpur. Its work spans programming languages, formal methods, artificial intelligence and software engineering. Write for researchers, prospective students and group members. Verify changes to affiliations, papers and lab instructions against primary sources.

## Site structure

- Edit `index.html` for the hero, interactive trace, research topics, publications and lab handbook. It also contains SEO metadata, JSON-LD and the small script that opens handbook entries from URL fragments. Preserve existing IDs and links.
- Edit `styles.css` for layout, responsive breakpoints, motion and trace states. The trace uses native inputs and CSS `:has()`.
- Keep icons, `social.png` and both QR images in the repository root. Add new public assets to the copy list in `build.sh`. Pages serves generated `dist/` files. The legacy `index.php` is outside the build.

## Design and implementation

Use semantic HTML, two-space indentation and descriptive lowercase class names. Reuse the black, light blue, white and purple palette defined in CSS. Keep controls keyboard accessible, focus visible and motion optional through `prefers-reduced-motion`. Match the existing static architecture. No npm install is needed.

## Build and verification

Run from this repository’s root.

```sh
sh build.sh
python3 -m http.server 8080 --directory dist
```

Open http://localhost:8080 and rebuild after edits. There is no automated test suite. Check mobile and desktop widths, keyboard navigation, publication links, calendar and QR images. At `/#meeting`, the calendar entry should open automatically. Test −3, 0 and 3. Only zero should fail the strict assertion. All three should pass with ≥ enabled.

## Cloudflare Pages and contributions

Use framework preset None, build command `sh build.sh` and output directory `dist`. Set `SITE_URL` to the production HTTPS origin. The build falls back to `CF_PAGES_URL`. Without either variable, URLs stay relative and the sitemap is omitted. See [README.md](README.md).

Use short, descriptive commit summaries. Keep generated files out of commits. In pull requests, summarize changes, link relevant issues, report checks and include desktop and mobile screenshots for visual updates.
