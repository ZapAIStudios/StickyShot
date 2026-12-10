#!/bin/sh
# StickyShot's guard. launchd runs this at login and every 15 seconds.
# If StickyShot isn't running (after a restart, crash or force quit) but left the
# built-in macOS screenshot preview switched off, it switches the preview back on
# the way the user had it. When StickyShot is running it does nothing.
pgrep -xq StickyShot && exit 0
saved=$(defaults read com.zapaistudios.stickyshot savedSystemThumbnail 2>/dev/null) || exit 0
case "$saved" in
  true)  defaults write com.apple.screencapture show-thumbnail -bool true ;;
  false) defaults write com.apple.screencapture show-thumbnail -bool false ;;
  *)     defaults delete com.apple.screencapture show-thumbnail 2>/dev/null ;;
esac
defaults delete com.zapaistudios.stickyshot savedSystemThumbnail
killall screencaptureui 2>/dev/null
exit 0
