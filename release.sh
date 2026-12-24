#!/bin/bash
# Builds "Blood Writer.exe" with its logo into release/. Run from WSL in this folder.
# The program is built from a copy with short file, namespace and function names, because every
# function's name and place is stored in it: that alone saves over 20 KB.
set -e
here=$(pwd)
w=$(mktemp -d)
trap 'rm -rf "$w"' EXIT
mkdir "$w/app" "$w/logo"
cp ./*.blood "$w/app/"
cp ./*.blood "$w/logo/"
(
    cd "$w/app"
    rm ./*_tests.blood brand.blood
    i=1
    for f in *.blood; do
        [ "$f" = package.blood ] && continue
        mv "$f" "$(echo abcdefghijklmnopqrstuvwxyz | cut -c$i).blood"
        i=$((i + 1))
    done
    sed -i 's/^namespace writer$/namespace b/' ./*.blood
    sed -i 's/"writer.main"/"b.main"/; s/"writer"/"b"/' package.blood
    # Function names of this program only: none that the standard library also uses, and none that
    # is part of a text.
    grep -rhoP '\bfn (\w+\.)*\K\w+' /opt/blood/src/*/std --include='*.blood' | sort -u > ../taken
    sed "s/'\\\\\\?\"'//g" [a-z].blood | grep -oP '"(\\.|[^"\\])*"' | grep -oP '\w+' | sort -u >> ../taken
    echo main >> ../taken
    grep -hoP '\bfn (\w+\.)*\K[a-z]\w{3,}' [a-z].blood | sort -u | grep -vxFf ../taken |
        awk '{ printf "s/\\b%s\\b/q%s/g\n", $1, NR }' > ../short
    if grep -qwP 'q\d+' [a-z].blood; then echo "a name like q1 is already used"; exit 1; fi
    [ "$(wc -l < ../taken)" -gt 1000 ] && sed -i -f ../short [a-z].blood
    # "generic" keeps it running on processors without AVX2, from before 2013.
    BLOOD_CPU=generic LIB="${BLOOD_WINLIBS:-/opt/blood/winlibs-gui}" blood build b.main --target x86_64-pc-windows-msvc --opt z --lto full -o "Blood Writer.exe" 2>&1 | tail -3
) &
program=$!
(
    cd "$w/logo"
    sed -i 's/entry: "writer.main"/entry: "brand.main"/' package.blood
    # The logo is packed once, so it can look longer for the smallest result.
    sed -i 's/tries < 24 {/tries < 4000 {/' pack.blood
    blood build brand.main -o brand 2>&1 | tail -3
) &
wait $program
wait
cd "$w/app"
"$w/logo/brand"
mkdir -p "$here/release"
cp "Blood Writer.exe" "$here/release/"
ls -l "$here/release"
