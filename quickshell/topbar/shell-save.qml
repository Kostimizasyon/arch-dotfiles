import Quickshell
import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

import "./config/controls/"
import "./config/workspace/"
import "./config/clock/"
import "./config/Colors/"

PanelWindow {
    id: root

    anchors.top: true
    anchors.left: true
    anchors.right: true
    implicitHeight: 52

    color: "transparent"

    Item {
        anchors.fill: parent
        anchors.leftMargin: 25
        anchors.rightMargin: 25
        anchors.topMargin: 10

        // left group
        Workspace {
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
        }

        // center group
        Clock {
            anchors.centerIn: parent
            powerSaveMode: true
        }

        // right group
        ControlRowSave {
            rootWindow: root
            powerSaveMode: true
            anchors.right: parent.right
            anchors.verticalCenter: parent.verticalCenter
        }
    }
}
