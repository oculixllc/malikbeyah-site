#!/usr/bin/env bash
# Usage: ./finalize.sh yourdomain.com
# Replaces the placeholder domain in every file, ready to deploy.
set -euo pipefail
[ $# -eq 1 ] || { echo "usage: $0 yourdomain.com"; exit 1; }
for f in index.html llms.txt llms-full.txt robots.txt sitemap.xml; do
  sed -i.bak "s#https://YOURDOMAIN.com#https://$1#g" "$f" && rm -f "$f.bak"
done
grep -rn "YOURDOMAIN" . && echo "placeholders remain" || echo "done: all placeholders replaced"
