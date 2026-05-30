import QtQuick
import QtQuick.Controls
import QtCharts
import QtQuick.Effects

Item {
    width: 540
    height: 200

    Rectangle {
        id: card
        anchors.fill: parent
        radius: 20
        color: "#0f1523"

        ChartView {
            anchors.fill: parent
            antialiasing: true
            backgroundColor: "transparent"
            plotAreaColor: "transparent"

            LineSeries {
                name: "Data"

                XYPoint { x: 0.5; y: 0.5 }
                XYPoint { x: 1.1; y: 2.0 }
                XYPoint { x: 1.9; y: 3.3 }
                XYPoint { x: 2.1; y: 2.1 }
                XYPoint { x: 5.0; y: 4.9 }
            }
        }
    }

    // SHADOW
    DropShadow {
        anchors.fill: card
        source: card

        radius: 25
        samples: 30
        color: "#80000000"
        horizontalOffset: 4
        verticalOffset: 6
    }
}