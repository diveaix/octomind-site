#!/bin/sh
# Render runs this before each publish. Link previews need the picture's full address, and only Render knows the site's.
set -e
site="${SITE_URL:-$RENDER_EXTERNAL_URL}"
[ -n "$site" ] || { echo "No site address, so link previews won't show a picture."; exit 0; }
sed -i "s#content=\"\./share\.png\"#content=\"${site%/}/share.png\"#" public/*.html
echo "Link previews use ${site%/}/share.png"
