import QtQuick
import QtQuick.Layouts
import Quickshell
import Quickshell.Services.Mpris
import Quickshell.Wayland
import Quickshell.Widgets
import qs
import qs.Components
import qs.Utilities

BarModule {
        id: root

        property string icon: "music_note_2"

        property var player: {
                const players = Mpris.players.values

                // prioritize strawberry music player when playing
                // NOTE: to check dbus names of processes, run `qdbus`
                const strawberryPlayer = players.find(p => p.dbusName === "org.mpris.MediaPlayer2.strawberry" && 
                p.playbackState !== MprisPlaybackState.Stopped) 
                const feishinPlayer = players.find(p => p.dbusName === "org.mpris.MediaPlayer2.Feishin" && 
                p.playbackState !== MprisPlaybackState.Stopped) 
                const fallbackPlayer = players.find(p => p.isPlaying) || 
                players.find(p => p.playbackState === MprisPlaybackState.Paused) ||
                players[0]

                return strawberryPlayer || feishinPlayer || fallbackPlayer || null
        }

        WrapperMouseArea {
                BarIconText {
                        text: icon
                }

                anchors.fill: parent
                resizeChild: false

                onClicked: {
                        if (popup.visible) {
                                PopupSingleton.close(popup)
                        } else {
                                PopupSingleton.open(popup)
                        }
                }

                // change button color on click
                // onPressed: {
                //         root.color = Theme.dark0
                // }
                // onReleased: {
                //         root.color = Theme.background
                // }
        }

        PopupWindow {
                id: popup

                visible: false
                grabFocus: true

                implicitWidth: Math.ceil(menu.implicitWidth)
                implicitHeight: Math.ceil(menu.implicitHeight)

                anchor.item: root

                anchor.edges: Edges.Bottom
                anchor.gravity: Edges.Bottom
                anchor.adjustment: PopupAdjustment.Slide

                MprisMenu {
                        id: menu
                        player: root.player
                }
        }
}
