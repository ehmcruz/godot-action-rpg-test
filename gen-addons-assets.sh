#!/usr/bin/env bash
# Packs all image and sound files from assets/ into assets.tar.gz, keeping the folder structure

set -euo pipefail

cd "$(dirname "${BASH_SOURCE[0]}")"

output="assets.tar.gz"
extensions="png|jpg|jpeg|webp|svg|bmp|tga|gif|exr|hdr|wav|ogg|mp3|flac"

file_list="$(mktemp)"
trap 'rm -f "$file_list"' EXIT

# All folders (even empty ones), plus image and sound files
find assets -regextype posix-extended \( -type d -o -type f -iregex ".*\.($extensions)" \) -print0 | sort -z > "$file_list"

# --no-recursion stops tar from adding every file inside the listed folders
tar -czf "$output" --no-recursion --null -T "$file_list"

# Pack the addons folder, excluding its placeholder file.
tar -czf addons.tar.gz --exclude='addons/.gitkeep' addons

echo "Contents of $output:"
# Read the list back from the archive and print it as an indented tree.
# "/" is swapped for \001 while sorting so each folder stays together with its contents.
tar -tzf "$output" --quoting-style=literal | tr '/' '\001' | LC_ALL=C sort | tr '\001' '/' | awk '{
	slash = sub(/\/$/, "") ? "/" : ""
	depth = split($0, parts, "/")
	printf "%*s%s%s\n", (depth - 1) * 4, "", parts[depth], slash
}'

echo "Created $output"
echo "Created addons.tar.gz"

