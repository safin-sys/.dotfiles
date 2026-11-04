pragma Singleton

import QtQuick
import Quickshell

// Tokyo Night palette, matching ~/.config/waybar/style.css
Singleton {
    // colors
    readonly property color bg: "#1a1b26"
    readonly property color surface: "#0f1419"
    readonly property color fg: "#a9b1d6"
    readonly property color dim: "#565f89"
    readonly property color blue: "#7aa2f7"
    readonly property color cyan: "#7dcfff"
    readonly property color green: "#73daca"
    readonly property color purple: "#bb9af7"
    readonly property color yellow: "#e0af68"
    readonly property color red: "#f7768e"

    // metrics
    readonly property int barHeight: 36
    readonly property int pillHeight: 26
    readonly property int radius: 8
    readonly property int gap: 6
    // waybar: margin-left/right 8, margin-top 3, module margin 5
    readonly property int screenMargin: 8
    readonly property int topMargin: 3
    readonly property int edgeMargin: 5

    // type
    // installed from Downloads to ~/.local/share/fonts/MonoLisa
    readonly property string fontFamily: "MonoLisa Nerd Font Mono"
    readonly property string monoFamily: "MonoLisa Nerd Font Mono"
    readonly property int fontSize: 13
    readonly property color text: "#e6e1cf"

    readonly property string configDir: Quickshell.env("HOME") + "/.config/quickshell"

    // hyprland calls
    readonly property string hyprctl: "hyprctl"
}
