#!/bin/sh
# Print the changelog section of the version a release tag names. Fails when the
# tag is not v<declared version> or the changelog has nothing for that version.
# Usage: release-notes.sh <tag>, e.g. release-notes.sh v2.0.0
set -eu
tag="$1"
version=$(dotnet msbuild src/SimpleOptics.fsproj -getProperty:Version)
if [ "$tag" != "v$version" ]; then
    echo "Tag $tag does not match the declared version $version" >&2
    exit 1
fi
# The link list at the end of the file would otherwise belong to the last section.
notes=$(awk -v heading="## [$version]" '
    /^## / || /^\[[^]]+\]: / { in_section = 0 }
    index($0, heading) == 1 { in_section = 1; next }
    in_section' CHANGELOG.md)
if [ -z "$notes" ]; then
    echo "CHANGELOG.md has no entries for version $version" >&2
    exit 1
fi
echo "$notes"
