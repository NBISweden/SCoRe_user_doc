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

urls=$(egrep -R "click " --include=*.md | egrep -o "click [a-z][a-z_]* \"[A-Za-z0-9_:\\./\\-]+" | cut -d " " -f 3 | cut -c2- )
for url in ${urls}; do
  echo "URL: ${url}"
  status=$(curl --silent --location --output /dev/null --max-time 30 --retry 3 --retry-all-errors --write-out '%{http_code}' "${url}")
  # Same status codes as in mlc_config.json, except 0 (i.e. no response)
  if [[ "${status}" =~ ^(200|403|418|429|503)$ ]]; then
    echo "OK: URL exists: ${url} (status ${status})"
  else
    echo "ERROR: URL check failed: ${url} (status ${status})"
    error_code=42
  fi
done

exit ${error_code}


