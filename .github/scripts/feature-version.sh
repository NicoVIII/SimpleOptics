#!/bin/sh
# Print the version devcontainer.json pins for a feature, so CI installs the
# same tool version as the devcontainer without stating one of its own.
# Usage: feature-version.sh <feature-name> [<option>], where the option defaults
# to "version", e.g. feature-version.sh just, feature-version.sh node pnpmVersion
set -eu
name="$1"
option="${2:-version}"
# devcontainer.json is JSONC: drop whole-line comments before jq reads it.
version=$(sed -E '/^[[:space:]]*\/\//d' .devcontainer/devcontainer.json |
    jq -er --arg name "$name" --arg option "$option" \
        '.features | to_entries[] | select(.key | test("/" + $name + "(:[^/]*)?$")) | .value[$option]')
echo "$version"
