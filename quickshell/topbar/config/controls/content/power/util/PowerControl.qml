import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Controls.impl
import Quickshell
import Quickshell.Io

import "../../../../Colors/"
import "../../../../Sizes/"

Button {
    id: root

    required property string label
    required property string image
    property var command: []

    background: Rectangle {
        color: "transparent"
    }

    RowLayout {
        spacing: 5

        IconImage {
            Layout.preferredHeight: Sizes.squareIcon
            Layout.preferredWidth: Sizes.squareIcon
            source: root.image
            color: Colors.foregroundColor
            Layout.alignment: Qt.AlignVCenter
        }
        Text {
            text: root.label
            color: Colors.foregroundColor
            font.pixelSize: 14
            Layout.alignment: Qt.AlignVCenter
        }
    }

    Process {
        id: process
        running: false
        command: root.command
    }

    onClicked: {
        process.running = true
    }
}
