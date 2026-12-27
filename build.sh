#!/bin/sh
# Render runs this before each publish. Link previews need the picture's full address, search engines need each page's, and only Render knows the site's.
set -e
site="${SITE_URL:-$RENDER_EXTERNAL_URL}"
[ -n "$site" ] || { echo "No site address, so link previews won't show a picture."; exit 0; }
sed -i "s#content=\"\./share\.png\"#content=\"${site%/}/share.png\"#; s#rel=\"canonical\" href=\"\./#rel=\"canonical\" href=\"${site%/}/#" public/*.html
echo "Link previews use ${site%/}/share.png"
