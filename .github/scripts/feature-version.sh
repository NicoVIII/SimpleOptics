#!/bin/sh
# Print the version devcontainer.json pins for a feature, so CI installs the
# same tool version as the devcontainer without stating one of its own.
# Usage: feature-version.sh <feature-name>, e.g. feature-version.sh just
set -eu
name="$1"
# devcontainer.json is JSONC: drop whole-line comments before jq reads it.
version=$(sed -E '/^[[:space:]]*\/\//d' .devcontainer/devcontainer.json |
    jq -er --arg name "$name" \
        '.features | to_entries[] | select(.key | test("/" + $name + "(:[^/]*)?$")) | .value.version')
echo "$version"
