#!/usr/bin/env bash

if ! command -v aft-mtp-mount &>/dev/null; then
  sudo pacman -S android-file-transfer --noconfirm
  echo ":: Dependencies installed..."
fi

mkdir -p "$HOME/phone"

# Clear any broken mount first, or exit if already mounted cleanly
if mountpoint -q "$HOME/phone"; then
  notify-send "Android phone is already mounted."
  exit 0
else
  fusermount -uz "$HOME/phone" 2>/dev/null
fi

if aft-mtp-mount "$HOME/phone"; then
  notify-send "Android phone mounted" "Unmount before unplugging."
else
  notify-send "Mount failed" "Unlock phone and select File Transfer (MTP)."
  exit 1
fi
