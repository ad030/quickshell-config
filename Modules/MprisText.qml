import QtQuick
import QtQuick.Layouts
import Quickshell.Widgets
import Quickshell.Services.Mpris
import qs.Components

WrapperItem {
        id: textContainer

        implicitWidth: Math.min(210, text1.implicitWidth) // width of text is at most 210, then scrolling begins
        implicitHeight: text1.implicitHeight
        clip: true

        property var player;

        property string trackTitle: player?.trackTitle || "Unknown Title"
        property string artist: player?.trackAlbumArtist || player?.trackArtist || "Unknown Artist"

        // only show if player is not stopped
        // format: <artist> - <title>
        property string finalText: player && player.playbackState !== MprisPlaybackState.Stopped ? artist + " - " + trackTitle : "..."

        property int gap: 30 // gap between current and next string
        property bool needsScroll: text1.implicitWidth > textContainer.width // only need to scroll if string is longer than implicit width

        // store two text items in row for infinite scrolling
        // (need second item to appear from right after end of first)
        RowLayout {
                id: scrollingTextRow

                spacing: textContainer.gap
                x: 0

                BarText {
                        id: text1
                        text: finalText
                }
                BarText {
                        id: text2
                        text: finalText
                        visible: textContainer.needsScroll
                }
        }

        onNeedsScrollChanged: resetScroll()
        Component.onCompleted: resetScroll()

        function onFinalTextChanged() { textContainer.resetScroll() }

        function resetScroll() {
                scrollAnim.stop()
                scrollingTextRow.x = 0
                if (needsScroll) {
                        scrollAnim.start()
                }
        }

        // scroll through artist and title text continuously
        NumberAnimation {
                id: scrollAnim
                target: scrollingTextRow
                property: "x"
                running: false

                loops: Animation.Infinite
                easing.type: Easing.Linear

                // scroll animation ends exactly at beginning of second text item
                // decreasing x = scrolling text to left
                from: 0
                to: -(text1.implicitWidth + textContainer.gap) 
                duration: Math.max(0, (text1.implicitWidth + textContainer.gap) * 40)
        }
}

