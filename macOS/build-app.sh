#!/bin/zsh
set -euo pipefail

script_dir="${0:A:h}"
app_dir="$script_dir/build/System Pulse.app"
binary_dir="$app_dir/Contents/MacOS"
resources_dir="$app_dir/Contents/Resources"
macmon_bin="${MACMON_BIN:-}"
if [[ -z "$macmon_bin" || ! -x "$macmon_bin" ]]; then
  if [[ -x "/opt/homebrew/bin/macmon" ]]; then
    macmon_bin="/opt/homebrew/bin/macmon"
  elif [[ -x "$HOME/.local/bin/macmon" ]]; then
    macmon_bin="$HOME/.local/bin/macmon"
  elif command -v macmon >/dev/null 2>&1; then
    macmon_bin="$(command -v macmon)"
  fi
fi

macmon_license="${MACMON_LICENSE:-}"
if [[ -z "$macmon_license" || ! -f "$macmon_license" ]]; then
  if [[ -f "/opt/homebrew/opt/macmon/LICENSE" ]]; then
    macmon_license="/opt/homebrew/opt/macmon/LICENSE"
  elif [[ -f "$HOME/.local/share/macmon/LICENSE" ]]; then
    macmon_license="$HOME/.local/share/macmon/LICENSE"
  elif [[ -f "/tmp/LICENSE" ]]; then
    macmon_license="/tmp/LICENSE"
  fi
fi

cd "$script_dir"
swift build -c release
if [[ -z "$macmon_bin" || ! -x "$macmon_bin" ]]; then
  echo "macmon is required to build System Pulse. Install it with: brew install macmon" >&2
  exit 1
fi

rm -rf "$app_dir"
mkdir -p "$binary_dir" "$resources_dir"
cp "$script_dir/.build/release/SystemPulseMac" "$binary_dir/SystemPulseMac"
cp "$macmon_bin" "$resources_dir/macmon"
if [[ -n "$macmon_license" && -f "$macmon_license" ]]; then
  cp "$macmon_license" "$resources_dir/macmon-LICENSE"
fi
cp "$script_dir/Info.plist" "$app_dir/Contents/Info.plist"
codesign --force --deep --sign - "$app_dir"
echo "Created: $app_dir"
