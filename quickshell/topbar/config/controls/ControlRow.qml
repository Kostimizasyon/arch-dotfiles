import QtQuick
import QtQuick.Layouts

import "./content/audio/"
import "./content/internet/"
import "./content/brightness/"
import "./content/power/"
import "./content/battery/"
import "../Colors/"
import "../Sizes/"
RowLayout {
    id: root
    required property var rootWindow
    spacing: 10

    Rectangle {
        id: background

        Layout.alignment: Qt.AlignVCenter
        implicitWidth: row.implicitWidth + 24
        implicitHeight: Sizes.barHeight
        color: Colors.backgroundColor
        radius: 8

        RowLayout {
            id: row
            anchors.centerIn: parent
            spacing: 12

            InternetControl { rootWindow:  root.rootWindow}
            AudioControl { rootWindow:  root.rootWindow}
            BrightnessControl { rootWindow: root.rootWindow }
            BatteryControl {}
        }
    }

    Rectangle {
        id: powerBackground

        Layout.alignment: Qt.AlignVCenter
        implicitWidth: powerRow.implicitWidth + 20
        implicitHeight: Sizes.barHeight
        color: Colors.backgroundColor
        radius: 8

        RowLayout {
            id: powerRow
            anchors.centerIn: parent

            PowerControl {
                rootWindow: root.rootWindow
            }
        }
    }
}
