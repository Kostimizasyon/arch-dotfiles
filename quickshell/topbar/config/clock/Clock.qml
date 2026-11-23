import QtQuick
import QtQuick.Controls

import "../Colors/"
import "../Sizes/"

Rectangle {
    id: root

    property bool powerSaveMode: false
    readonly property string timeFormat: powerSaveMode ? "HH:mm" : "HH:mm:ss"

    function formatTime() {
        return Qt.formatDateTime(new Date(), timeFormat)
    }

    onPowerSaveModeChanged: {
        if (!clock.showDate) {
            clock.text = formatTime()
        }
    }

    implicitWidth: timeMetrics.width + 24
    implicitHeight: Sizes.barHeight
    width: implicitWidth
    height: implicitHeight
    color: Colors.backgroundColor
    radius : Sizes.circularRadius

    TextMetrics {
        id: timeMetrics
        font.pixelSize: Sizes.fontSize + 2
        text: root.powerSaveMode ? "88:88" : "88:88:88"
    }

    Text {
        id: clock

        property bool showDate : false

        anchors.centerIn: parent
        text: root.formatTime()
        color: Colors.foregroundColor
        font.pixelSize: Sizes.fontSize + 2

        Timer {
            id: defaultTimer
            interval: root.powerSaveMode ? 45000 : 1000
            running: true
            repeat: true
            onTriggered: {
                clock.text = root.formatTime()
            }
        }
        
        Timer {
            id: dateTimer
            interval: 5000
            running: false
            onTriggered: {
                clock.text = root.formatTime()
                clock.showDate = false
                defaultTimer.start()
            }
        }

    }

    MouseArea {
        anchors.fill:parent
        onClicked: {
            if (!clock.showDate) {
                    clock.showDate = true
                    clock.text = Qt.formatDateTime(new Date(), "dd/MM")
                    defaultTimer.stop()
                    dateTimer.start()
            }
            else {
                    clock.showDate = false
                    clock.text = root.formatTime()
                    dateTimer.stop()
                    defaultTimer.start()
            }
        }
    }

}
