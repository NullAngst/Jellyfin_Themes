#!/usr/bin/env bash
# Joins the files in src/lamphouse into the two finished themes in Themes/.
#   bash build.sh      write the themes
#   bash build.sh -c   change nothing, fail if the themes don't match src
set -euo pipefail
LC_ALL=C
export LC_ALL

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
src=$root/src/lamphouse
fonts=$root/src/fonts
out=$root/Themes

# Later files win over earlier ones, so the order matters.
parts=(
    jellyfin_variables
    headings
    forms
    menus_and_dialogs
    page_light
    top_bar
    library_toolbar
    cards
    poster_glow
    library_tiles
    details_page
    episode_list
    video_player
    now_playing_bar
    sign_in
)

fail() {
    printf '%s\n' "$1" >&2
    exit 1
}

require_commands() {
    local missing=() name
    for name in base64 cat cmp dirname grep mkdir mktemp mv rm tr; do
        command -v "$name" >/dev/null 2>&1 || missing+=("$name")
    done
    [ "${#missing[@]}" -eq 0 ] || fail "Missing commands: ${missing[*]}"
}

# The font goes inside the CSS because the theme may not load anything from
# outside. Browsers skip the alphabets a page doesn't use.
font_face() {
    local file=$1 range=$2
    printf '@font-face {\n    font-family: Lamphouse;\n    font-style: normal;\n    font-weight: 700;\n    font-display: swap;\n'
    printf '    src: url(data:font/woff2;base64,'
    base64 <"$fonts/$file" | tr -d '\n'
    printf ') format("woff2");\n    unicode-range: %s;\n}\n\n' "$range"
}

heading_font() {
    printf '%s\n' \
        '/* --- Heading font ---------------------------------------------------------' \
        '   Sofia Sans Extra Condensed, Copyright 2019 The Sofia Sans Project Authors' \
        '   (https://github.com/lettersoup/Sofia-Sans). SIL Open Font License 1.1:' \
        '   https://openfontlicense.org */'
    font_face sofia_sans_extra_condensed_latin.woff2 'U+0000-00FF, U+0131, U+0152-0153, U+02BB-02BC, U+02C6, U+02DA, U+02DC, U+2000-206F, U+20AC, U+2122, U+2212, U+2215'
    font_face sofia_sans_extra_condensed_latin_ext.woff2 'U+0100-0130, U+0132-0151, U+0154-02BA, U+1E00-1E9F, U+1EF2-1EFF, U+20A0-20AB, U+20AD-20C0'
    font_face sofia_sans_extra_condensed_cyrillic.woff2 'U+0301, U+0400-045F, U+0490-0491, U+04B0-04B1, U+2116'
    font_face sofia_sans_extra_condensed_greek.woff2 'U+0370-03FF'
}

build_theme() {
    local palette=$1 part
    cat -- "$src/$palette.css"
    printf '\n'
    for part in "${parts[@]}"; do
        cat -- "$src/$part.css"
        printf '\n'
    done
    heading_font
}

# Anything that would make a browser fetch from another server breaks the one
# rule this theme has.
check_no_outside_files() {
    if grep -n -E '@import|url\(["'\'']?(https?:)?//' "$1" >&2; then
        fail "$1 loads something from outside."
    fi
}

check_only=0
while getopts ':c' flag; do
    case $flag in
        c) check_only=1 ;;
        *) fail 'Usage: bash build.sh [-c]' ;;
    esac
done

require_commands
mkdir -p -- "$out"
work=$(mktemp -d "${TMPDIR:-/tmp}/lamphouse.XXXXXX")
trap 'rm -rf -- "$work"' EXIT

for version in dark light; do
    name=lamphouse_$version.css
    build_theme "palette_$version" >"$work/$name"
    check_no_outside_files "$work/$name"
    if [ "$check_only" -eq 1 ]; then
        cmp -s -- "$work/$name" "$out/$name" || fail "Themes/$name is out of date. Run: bash build.sh"
        printf 'Themes/%s matches src\n' "$name"
    else
        mv -- "$work/$name" "$out/$name"
        printf 'Wrote Themes/%s\n' "$name"
    fi
done
