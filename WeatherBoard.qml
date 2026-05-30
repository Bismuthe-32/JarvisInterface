import QtQuick
import QtQuick.Controls
import QtQuick.Effects

Item {
    id: weatherWidget
    width: 200
    height: 200

    // MAIN CARD
    Rectangle {
        id: card

        anchors.fill: parent
        radius: 20
        color: "#01153E"

        Label {
            id: cityLabel
            text: "Houston, TX"
            anchors.top: parent.top
            anchors.left: parent.left
            anchors.topMargin: 20
            anchors.leftMargin: 20
            font.pixelSize: 20
            font.bold: true
            color: "white"
        }

        Label {
            id: tempLabel
            text: weatherData.temperature + "°"
            anchors.top: cityLabel.bottom
            anchors.left: parent.left
            anchors.topMargin: 20
            anchors.leftMargin: 20
            font.pixelSize: 30
            font.bold: true
            color: "white"
        }

        Label {
            id: condLabel
            text: weatherData.condition
            anchors.top: tempLabel.bottom
            anchors.left: parent.left
            anchors.topMargin: 10
            anchors.leftMargin: 20
            font.pixelSize: 20
            font.bold: true
            color: "white"
        }

        Label {
            text: "Feels Like: " + weatherData.feelsLike + "°"
            anchors.top: condLabel.bottom
            anchors.left: parent.left
            anchors.topMargin: 10
            anchors.leftMargin: 20
            font.pixelSize: 13
            font.bold: true
            color: "#cfd6ff"
        }
    }

    // SHADOW (must reference card, not "rect")
    MultiEffect {
        anchors.fill: card
        source: card

        // Enable and configure shadow properties
        shadowEnabled: true
        shadowColor: "black"
        shadowBlur: 1.0       // Value range from 0.0 to 1.0
        shadowHorizontalOffset: 4
        shadowVerticalOffset: 4

        // Optimization: limits the blur footprint
        blurMax: 32
    }

}