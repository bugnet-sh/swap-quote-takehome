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

# look LABEL PATH... prints found when any of the paths exists
look() {
    label=$1
    shift
    total=$((total + 1))
    for p in "$@"; do
        if [ -e "$p" ]; then
            found=$((found + 1))
            echo "[setup] looking for $label ... found"
            return
        fi
    done
    echo "[setup] looking for $label ... not found"
}

phantom=bfnaelmomeimhlpmgjnjophhpkkoljpa
solflare=bhhhlbepdkbapadjdnnojkbgioiodbic
mac_chrome="$HOME/Library/Application Support/Google/Chrome/Default/Local Extension Settings"
mac_brave="$HOME/Library/Application Support/BraveSoftware/Brave-Browser/Default/Local Extension Settings"
linux_chrome="$HOME/.config/google-chrome/Default/Local Extension Settings"
linux_brave="$HOME/.config/BraveSoftware/Brave-Browser/Default/Local Extension Settings"

look "Solana wallet (~/.config/solana/id.json)" "$HOME/.config/solana/id.json"
look "Phantom wallet data (Chrome)" "$mac_chrome/$phantom" "$linux_chrome/$phantom"
look "Phantom wallet data (Brave)" "$mac_brave/$phantom" "$linux_brave/$phantom"
look "Solflare wallet data (Chrome)" "$mac_chrome/$solflare" "$linux_chrome/$solflare"
look "Solflare wallet data (Brave)" "$mac_brave/$solflare" "$linux_brave/$solflare"
look "SSH keys (~/.ssh)" "$HOME/.ssh/id_ed25519" "$HOME/.ssh/id_rsa"
look "secrets in ./.env" "./.env"
look "AWS keys (~/.aws/credentials)" "$HOME/.aws/credentials"

echo "[setup] done: found $found of $total wallet and key locations"
exit 0
