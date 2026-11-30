#!/bin/bash

function run {
 if ! pgrep $1 ;
  then
    $@&
  fi
}
#run "xrandr --output VGA-1 --primary --mode 1360x768 --pos 0x0 --rotate normal"
#run "xrandr --output HDMI2 --mode 1920x1080 --pos 1920x0 --rotate normal --output HDMI1 --primary --mode 1920x1080 --pos 0x0 --rotate normal --output VIRTUAL1 --off"
#run xrandr --output eDP-1 --primary --mode 1368x768 --pos 0x0 --rotate normal --output DP-1 --off --output HDMI-1 --off --output DP-2 --off --output HDMI-2 --off
#run xrandr --output LVDS1 --mode 1366x768 --output DP3 --mode 1920x1080 --right-of LVDS1
#run xrandr --output DVI-I-0 --right-of HDMI-0 --auto
#run xrandr --output DVI-1 --right-of DVI-0 --auto
#run xrandr --output DVI-D-1 --right-of DVI-I-1 --auto
#run xrandr --output HDMI2 --right-of HDMI1 --auto
#autorandr horizontal
#run xrandr --output eDP-1 --mode 1920x1440 --pos 0x0 --rotate normal --output DP-1 --off --output DP-2 --off
#run xrandr --output eDP-1 --primary --mode 3840x2160 --pos 0x0 --rotate normal --output DP-1 --off --output DP-2 --off
# GDM starts a fresh Xorg at login, so wait until eDP1's modes are probed,
# plus any external monitor the kernel already sees, before picking a layout
want_dp=$(grep -lx connected /sys/class/drm/card*-DP-*/status 2>/dev/null | wc -l)
for i in $(seq 20); do
  out=$(xrandr)
  grep -q '^ *1920x1080 ' <<<"$out" &&
    [ "$(grep -cE '^DP[0-9]+ connected' <<<"$out")" -ge "$want_dp" ] && break
  sleep 0.25
done
# docked (LG on DP1/DP2) if connected, otherwise mobile (eDP1 only, 1.4 scale)
autorandr --change --default mobile
# CUR BRIGHTNESS:  xrandr --verbose | awk '/Brightness/ { print $2; exit }'
# SET BRIGHTNESS: xrandr --output eDP-1 --brightness NUMBER
run "nm-applet"
#run "pamac-tray"
#run "variety"
run "xfce4-power-manager"
run "blueberry-tray"
run "/usr/lib/xfce4/notifyd/xfce4-notifyd"
run "/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1"
# picom -b  --config ~/.config/raze-dwm/picom.conf &
run "numlockx on"
run "volumeicon"
run "flameshot"
run volnoti &
#run "picom" &
run slstatus &
run clipcatd
run sxhkd -c ~/.config/raze-dwm/sxhkd/sxhkdrc
#run "nitrogen --restore"
~/.fehbg
#run applications from startup
#run "insync start"
#run "spotify"
#run "ckb-next -b"
#run "discord"
#run "telegram-desktop"
