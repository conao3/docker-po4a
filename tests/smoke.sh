#!/usr/bin/env bash
set -euo pipefail

image=${1:?Usage: smoke.sh IMAGE}

docker run --pull=never --rm --network none --cap-drop ALL "$image" --version
for tool in po4a-gettextize po4a-normalize po4a-translate po4a-updatepo; do
    docker run --pull=never --rm --network none --cap-drop ALL --entrypoint "$tool" "$image" --version
done

# Extract a real message from a synthetic manual page, without a host mount.
docker run --pull=never --rm -i --network none --cap-drop ALL --entrypoint /bin/sh "$image" -s <<'CONTAINER'
set -eu
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat > "$tmp/smoke.1" <<'MAN'
.TH SMOKE 1
.SH NAME
smoke \- po4a smoke test
.SH DESCRIPTION
This is a translation fixture.
MAN
cat > "$tmp/po4a.cfg" <<'CFG'
[po4a_langs] fr
[po4a_paths] smoke.pot $lang:smoke.$lang.po
[type: man] smoke.1 $lang:smoke.$lang.1
CFG
cd "$tmp"
po4a --no-translations po4a.cfg
grep -Fx 'msgid "This is a translation fixture."' smoke.pot
CONTAINER
