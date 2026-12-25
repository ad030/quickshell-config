import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Widgets
import qs
import qs.Style
import qs.Components
import qs.Services

BarModule {
        required property ShellScreen screen

        BarText {
                text: NiriService.focusedWindow?.title ?? ""
                elide: Text.ElideRight
        }
}
