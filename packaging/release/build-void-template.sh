#!/usr/bin/env bash
# Produce a checksum-correct Void template for a release.
# Usage: build-void-template.sh <version> <source-tarball> <output-dir>
set -euo pipefail

version="${1:?version required}"
source_tarball="${2:?source tarball required}"
outdir="${3:-dist}"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
sha="$(sha256sum "$source_tarball" | awk '{print $1}')"

# The template declares two distfiles (source tarball + Zig toolchain) and
# the checksum line must keep BOTH entries: the source sha for the tarball
# and the toolchain sha from the template. Replacing the whole line with a
# single hash made every published template fail xbps-src's checksum count.
zig_sha="$(sed -n 's/^checksum="[^ ]* \([^"]*\)"/\1/p' "$repo_root/packaging/void/template")"
if [ -z "$zig_sha" ]; then
    echo "failed to extract the Zig toolchain checksum from the template" >&2
    exit 1
fi

mkdir -p "$outdir"
sed -e "s/^version=.*/version=${version}/" \
    -e "s/^checksum=.*/checksum=\"${sha} ${zig_sha}\"/" \
    "$repo_root/packaging/void/template" \
    > "$outdir/acwm-${version}-void-template"
