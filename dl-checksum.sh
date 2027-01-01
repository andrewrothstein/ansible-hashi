#!/usr/bin/env bash
# Prints pinned checksums for HashiCorp apps, after verifying HashiCorp's signature on them.
# usage: dl-checksum.sh <app> <version>...   e.g. dl-checksum.sh vault 2.2.3 2.2.3+ent
set -euo pipefail
MIRROR=https://releases.hashicorp.com
# https://www.hashicorp.com/en/trust/security
FINGERPRINT=C874011F0AB405110D02105534365D9472D7468F

app=$1
shift
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
export GNUPGHOME=$dir/gpg
mkdir -m 700 "$GNUPGHOME"
curl -sSLf -o "$dir/key.asc" https://www.hashicorp.com/.well-known/pgp-key.txt
gpg --batch --quiet --import "$dir/key.asc" 2> /dev/null

for ver in "$@"; do
    sums=${app}_${ver}_SHA256SUMS
    url=$MIRROR/$app/$ver/$sums
    curl -sSLf -o "$dir/sums" "$url"
    curl -sSLf -o "$dir/sums.sig" "$url.sig"
    # the last field of VALIDSIG is the primary key's fingerprint
    status=$(gpg --batch --status-fd 1 --verify "$dir/sums.sig" "$dir/sums" 2> /dev/null || true)
    if ! grep -Eq "^\[GNUPG:\] VALIDSIG .* ${FINGERPRINT}\$" <<< "$status"; then
        echo "$url is not signed by HashiCorp's key $FINGERPRINT" >&2
        exit 1
    fi
    printf "  # %s\n  '%s':\n" "$url" "$ver"
    for platform in darwin_amd64 darwin_arm64 linux_amd64 linux_arm64 windows_amd64 windows_arm64; do
        awk -v f="${app}_${ver}_${platform}.zip" -v p="$platform" \
            '$2 == f { printf "    %s: sha256:%s\n", p, $1 }' "$dir/sums"
    done
done
