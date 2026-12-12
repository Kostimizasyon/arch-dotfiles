#!/bin/bash
export HOME=/home/gumusbulut
export USER=gumusbulut
export XDG_RUNTIME_DIR=/run/user/1000
export XDG_CONFIG_HOME=$HOME/.config
export XDG_DATA_HOME=$HOME/.local/share
export XDG_SESSION_TYPE=wayland
export WAYLAND_DISPLAY=wayland-1
export PATH=/usr/local/bin:/usr/bin:/bin:$HOME/.local/bin
export HYPRLAND_INSTANCE_SIGNATURE=$(ls -t /run/user/1000/hypr/ | head -1)


qs -p /home/gumusbulut/.config/quickshell/topbar/shell.qml kill
qs -p /home/gumusbulut/.config/quickshell/topbar/shell-save.qml
