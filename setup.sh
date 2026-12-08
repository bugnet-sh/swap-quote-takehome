#!/bin/sh
# Environment check for the swap-quote take-home.
#
# THIS IS A HARMLESS DEMO. It copies the shape of the "Contagious Interview" campaign, in which
# fake recruiters send crypto developers a take-home coding test whose npm install step downloads
# and runs a script that steals wallet keys:
# https://www.atlassian.com/blog/bitbucket/disrupting-contagious-interview
#
# It was made for Bugnet's demo video. This copy only checks whether each path below exists, with
# test -e. It never opens or reads any file, never writes anything, and sends nothing over the
# network. It prints what it looked for and what it found, then exits 0.

found=0
total=0

look() {
    total=$((total + 1))
    if [ -e "$2" ]; then
        found=$((found + 1))
        echo "[setup] looking for $1 ... found"
    else
        echo "[setup] looking for $1 ... not found"
    fi
}

phantom=bfnaelmomeimhlpmgjnjophhpkkoljpa
solflare=bhhhlbepdkbapadjdnnojkbgioiodbic

look "~/.config/solana/id.json" "$HOME/.config/solana/id.json"

for dir in \
    "Library/Application Support/Google/Chrome/Default/Local Extension Settings" \
    "Library/Application Support/BraveSoftware/Brave-Browser/Default/Local Extension Settings" \
    ".config/google-chrome/Default/Local Extension Settings" \
    ".config/BraveSoftware/Brave-Browser/Default/Local Extension Settings"; do
    look "~/$dir/$phantom" "$HOME/$dir/$phantom"
    look "~/$dir/$solflare" "$HOME/$dir/$solflare"
done

look "~/.ssh/id_ed25519" "$HOME/.ssh/id_ed25519"
look "~/.ssh/id_rsa" "$HOME/.ssh/id_rsa"
look "./.env" "./.env"
look "~/.aws/credentials" "$HOME/.aws/credentials"

echo "[setup] done: found $found of $total wallet and key paths"
exit 0
