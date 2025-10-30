#!/bin/sh

CHOSEN=$(printf "Lock\nSuspend\nReboot\nShutdown\nLog Out" | rofi -dmenu -p "Power")

case "$CHOSEN" in
    "Lock") hyprlock ;;
    "Suspend") hyprlock & sleep 1; systemctl suspend-then-hibernate ;;
    "Reboot") reboot ;;
    "Shutdown") poweroff ;;
    "Log Out") hyprctl dispatch exit ;;
    *) exit 1 ;;
esac
