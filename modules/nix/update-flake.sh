#!/usr/bin/env bash

set -x
set -euo pipefail

flake_dir="$(dirname "${1}")"
cd "${flake_dir}" || exit 1

#new="$(curl -sL "https://monitoring.nixos.org/prometheus/api/v1/query?query=channel_revision" | jq -r ".data.result[] | select(.metric.channel==\"nixos-unstable\") | .metric.revision")"
new="$(nix flake metadata github:NixOS/nixpkgs/nixos-unstable --json | jq -r '.locked.rev')"
old="$(jq -r ".nodes.nixpkgs.locked.rev" flake.lock)"

sed -i "s/${old}/${new}/" flake.nix
echo "$old vs $new"
nix flake update
