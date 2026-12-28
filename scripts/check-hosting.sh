#!/usr/bin/env bash
set -euo pipefail
jq -e '.projects.default=="kanasta-7ecdf" and .targets["kanasta-7ecdf"].hosting.portfolio==["mohammd-apps"]' .firebaserc
jq -e '.hosting | .target=="portfolio" and .public=="hosting" and (has("site")|not)' firebase.json
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fetch() {
  curl -fsSL --retry 3 --max-time 30 --proto '=https' "$1" -o "$tmp/body"
}
for file in apps/index.html hosting/apps/*/index.html download.html index.html .well-known/assetlinks.json update.json apps/masarifi-pro/update.json releases.json; do
  file=${file#hosting/}
  test -s "hosting/$file"
  if [[ $file == *.json ]]; then jq -e . "hosting/$file" >/dev/null; fi
  if [[ -n ${1:-} ]]; then
    route=${file%index.html}
    case "$file" in
      index.html) route=friend/hosting-check ;;
      download.html) route=download ;;
    esac
    fetch "$1/$route"
    cmp "hosting/$file" "$tmp/body"
  fi
done
for file in update.json apps/masarifi-pro/update.json; do
  jq -e '(.versionCode|type=="number") and (.downloadUrl|startswith("https://github.com/"))' "hosting/$file"
  if [[ -n ${1:-} ]]; then
    fetch "https://mohammd-apps.web.app/$file"
    jq -e --slurpfile live "$tmp/body" '($live[0].versionCode|type=="number") and .versionCode >= $live[0].versionCode' "hosting/$file"
    curl -fsSIL --retry 2 --max-time 45 --proto '=https' "$(jq -r .downloadUrl "hosting/$file")" >/dev/null
  fi
done
