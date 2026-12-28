#!/bin/sh
# Builds index.html (the GitHub Pages site) from post-machine.html.
# post-machine.html is written without <!doctype>/<head> so it can be published
# as a claude.ai artifact; this wraps it into a complete standalone document.
set -e
cd "$(dirname "$0")"
{
  printf '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
  printf '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
  printf '<meta name="description" content="Program Emil Post'"'"'s 1936 tape machine in a squared-paper exercise book. English, Russian and Latvian.">\n'
  printf '</head>\n<body>\n'
  cat post-machine.html
  printf '\n</body>\n</html>\n'
} > index.html
echo "wrote index.html"
