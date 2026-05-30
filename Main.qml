import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: root
    visible: true
    width: 800
    height: 480
    color: "#EEE"
    title: "Jarvis Dashboard"

    GridLayout {
        anchors.fill: parent
        anchors.margins: 20

        // WEATHER WIDGET (separate file)
        WeatherBoard {
            id: weatherBoard
            anchors.top: parent.top
            anchors.left: parent.left
        }
    }
}