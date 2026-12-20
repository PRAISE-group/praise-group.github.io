# PRAISE Group

The site is static HTML and CSS. Run `sh build.sh` to copy the public files into
`dist/`. Add any new assets to the copy list in `build.sh`.

## Cloudflare Pages

Connect the repository with the site files at its root. Select the production
branch containing your changes (`master` in this checkout). Choose **None** for
the framework preset, use `sh build.sh` as the build command and set the output
directory to `dist`. Leave the root directory blank.

To preview locally, run `python3 -m http.server 8080 --directory dist` and open
http://localhost:8080. Check the trace with all three inputs and open the
calendar and QR codes in the handbook.
