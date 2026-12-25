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

        RowLayout {
                spacing: 1

                Repeater {
                        model: NiriService.workspaces.filter(ws => ws.output === screen.name)

                        delegate: WrapperRectangle {        
                                id: wsItem

                                required property var modelData

                                color: modelData.is_focused ? CatppuccinFrappe.surface2 : CatppuccinFrappe.background
                                border.color: CatppuccinFrappe.surface1
                                border.width: 1

                                WrapperMouseArea {
                                        leftMargin: 5
                                        rightMargin: 5
                                        topMargin: 2
                                        bottomMargin: 2

                                        BarText {
                                                text: modelData.idx
                                        }

                                        onClicked: {
                                                NiriService.focusWorkspace(modelData.idx)
                                        }

                                        // change button color on click
                                        // onPressed: {
                                        //         wsItem.color = Theme.dark3
                                        // }
                                        // onReleased: {
                                        //         wsItem.color = Theme.dark4
                                        // }
                                }
                        }
                }
        }
}
