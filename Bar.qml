import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.Modules
import qs.Modules.Niri
import qs.Components

Variants {
        model: Quickshell.screens

        PanelWindow {
                id: barRoot;

                required property var modelData
                screen: modelData

                margins {
                        right: 1
                        bottom: 1 
                        top: 1 
                        left: 1
                }

                color: "transparent"

                anchors {
                        top: true
                        left: true
                        right: true
                }

                implicitHeight: 32

                // left modules

                BarRectangle {
                        anchors.fill: parent
                        resizeChild: true

                        Item {
                                RowLayout {
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter
                                        spacing: 4;

                                        PowerButton {
                                                inhibitorTarget: barRoot
                                        }
                                        Separator { }

                                        NiriWorkspaces {
                                                screen: modelData
                                        }
                                }

                                // centre modules
                                RowLayout {
                                        anchors.centerIn: parent
                                        anchors.verticalCenter: parent.verticalCenter
                                        spacing: 4;

                                        // NiriTitle { 
                                        //         screen: modelData
                                        //         Layout.maximumWidth: 400
                                        // }
                                }

                                // right modules
                                RowLayout {
                                        anchors.right: parent.right
                                        anchors.verticalCenter: parent.verticalCenter
                                        spacing: 4;

                                        Separator { }
                                        Mpris { }

                                        Separator { 
                                                visible: brightness.visible
                                        }
                                        Brightness { 
                                                id: brightness
                                        }

                                        Separator { }
                                        Volume { }

                                        Separator { }
                                        Network { }
                                        
                                        Separator { 
                                                visible: battery.visible
                                        }
                                        Battery { 
                                                id: battery
                                        }

                                        Separator { }
                                        Clock { }
                                }
                        }
                }
        }
}
