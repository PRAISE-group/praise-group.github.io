#!/bin/sh
set -eu
cd "$(dirname "$0")"
mkdir -p dist
cp index.html styles.css grouppage.png teamsinvite.png favicon.svg icon-*.png social.png dist/
printf 'User-agent: *\nAllow: /\n' > dist/robots.txt
rm -f dist/sitemap.xml

# Prefer a stable production origin over the deployment-specific Pages URL.
origin=${SITE_URL:-${CF_PAGES_URL:-}}
origin=${origin%/}
if [ -n "$origin" ]; then
  if ! printf '%s\n' "$origin" | grep -Eq '^https://[a-zA-Z0-9.-]+$'; then
    echo 'SITE_URL must be an HTTPS origin without a path.' >&2
    exit 1
  fi
  sed "s|href=\"\\./\"|href=\"$origin/\"|g; s|content=\"\\./|content=\"$origin/|g" index.html > dist/index.html
  printf '\nSitemap: %s/sitemap.xml\n' "$origin" >> dist/robots.txt
  cat > dist/sitemap.xml <<XML
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url><loc>$origin/</loc></url>
</urlset>
XML
fi
