import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Wayland
import Quickshell.Widgets
import qs
import qs.Components
import qs.Utilities

BarModule {
        id: root

        margin: 0

        // target status bar popupwindow as window for idle inhibitor
        property var inhibitorTarget

        WrapperMouseArea {
                anchors.fill: parent
                resizeChild: false

                // BarIconText {
                //         text: "power_settings_new"
                // }

                IconImage {
                        source: Qt.resolvedUrl("../nixos.svg")
                        implicitSize: 32
                }
                
                onClicked: mouse => {
                        if (popup.visible) {
                                PopupSingleton.close(popup)
                        } else {
                                PopupSingleton.open(popup)
                        }
                };
        }

        PopupWindow {
                id: popup

                visible: false;
                grabFocus: true;

                // needed so the menu isn't tiny
                implicitWidth: Math.ceil(menu.implicitWidth)
                implicitHeight: Math.ceil(menu.implicitHeight)

                anchor.item: root;
                anchor.adjustment: PopupAdjustment.Slide

                // anchor.edges: Edges.Bottom | Edges.Right
                // anchor.gravity: Edges.Bottom | Edges.Left
                anchor.edges: Edges.Bottom | Edges.Left
                anchor.gravity: Edges.Bottom | Edges.Right

                // anchor.margins.bottom: -4; // increase gap between button and menu

                PowerMenu {
                        id: menu
                        inhibitor: inhibitor
                }
        }


        IdleInhibitor {
                id: inhibitor;
                window: inhibitorTarget;
                enabled: false;
        }
}
