#!/bin/zsh
# Compiles Assets/Brand/AppIcon.icon (Icon Composer) into the two committed files
# the bundles ship: Assets.car for macOS 26 and OpenIsland.icns for older versions.
# Needs Xcode 26 or later. Run it only when the icon changes, then commit the result.
set -euo pipefail

brand_dir="$(cd "$(dirname "$0")/.." && pwd)/Assets/Brand"
output_dir="$(mktemp -d)"
trap 'rm -rf "$output_dir"' EXIT

xcrun actool "$brand_dir/AppIcon.icon" --compile "$output_dir" --platform macosx \
    --minimum-deployment-target 14.0 --app-icon AppIcon \
    --output-partial-info-plist "$output_dir/icon-info.plist" >/dev/null

cp "$output_dir/Assets.car" "$brand_dir/Assets.car"
cp "$output_dir/AppIcon.icns" "$brand_dir/OpenIsland.icns"
