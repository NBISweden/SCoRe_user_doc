#!/bin/bash
#
# Check if all the Mermaid URLS are valid URLs
# 
# Usage:
#
#   ./scripts/check_mermaid_urls.sh

if [[ "$PWD" =~ scripts$ ]]; then
    echo "FATAL ERROR."
    echo "Please run the script from the project root. "
    echo "Present working director: $PWD"
    echo " "
    echo "Tip: like this"
    echo " "
    echo "  ./scripts/check_mermaid_urls.sh"
    echo " "
    exit 42
fi

cd docs || exit 42

urls=$(egrep -R "click .*http" --include=*.md | egrep -o "click [a-z][a-z_]* \"http[A-Za-z0-9_:\\./\\-]+" | cut -d " " -f 3 | cut -c2- )
for url in ${urls}; do
  echo "URL: ${url}"
  if wget -q --method=HEAD ${url}; then
    echo "OK: URL exists: ${url}"
   else
    echo "ERROR: URL does not exist: ${url}"
    error_code=42
  fi
done

exit ${error_code}


