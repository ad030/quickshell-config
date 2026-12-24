import Quickshell
import QtQuick
import QtQuick.Layouts
import qs.Modules
import qs.Components

Variants {
        model: Quickshell.screens

        PanelWindow {
                id: barRoot;

                required property var modelData
                screen: modelData

                // margins {
                //         right: 0; 
                //         bottom: 2; 
                //         top: 0; 
                //         left: 0;
                // }

                color: "transparent"

                anchors {
                        top: true
                        left: true
                        right: true
                }

                implicitHeight: 36

                // left modules

                BarRectangle {
                        anchors.fill: parent
                        resizeChild: true

                        margin: 6

                        Item {
                                RowLayout {
                                        anchors.left: parent.left
                                        anchors.verticalCenter: parent.verticalCenter

                                        spacing: 4;
                                        NiriWorkspaces {
                                                screen: modelData
                                        }
                                }

                                // centre modules
                                RowLayout {
                                        anchors.centerIn: parent
                                        anchors.verticalCenter: parent.verticalCenter
                                        spacing: 4;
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

                                        Separator { }
                                        PowerButton {
                                                inhibitorTarget: barRoot
                                        }
                                }
                        }
                }
        }
}
