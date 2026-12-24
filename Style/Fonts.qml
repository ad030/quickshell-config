pragma Singleton

import Quickshell
import QtQuick

Singleton {
        id: root

        /* Fonts */
        readonly property string fontFamily: "MesloLGM Nerd Font";
        // readonly property string fontFamily: "Noto Sans Mono";
        readonly property string iconFontFamily: "Material Symbols Rounded";
        readonly property int fontSize: 14;
}
