import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    id: win
    visible: true
    width: 100
    height: 100
    x: 300
    y: 300
    title: "Cute"
    color: "transparent"
    flags: Qt.FramelessWindowHint | Qt.WindowStaysOnTopHint | Qt.Tool

    Image {
        id:pet
        anchors.fill:parent
        source: assetsDir + "/syp.png"
        width: 100
        height: 100
        fillMode: Image.PreserveAspectFit
        smooth: true
        mipmap: true
        antialiasing: true

        MouseArea {
            anchors.fill: parent
            onClicked: {
                animX.to = win.x + 150 
                animY.to = win.y + 50
                animX.start()
                animY.start()
            }
        }

        NumberAnimation { 
            id: animX 
            target: win 
            property: "x" 
            duration: 1200 
            easing.type: Easing.InOutQuad 
            }
        NumberAnimation { 
            id: animY 
            target: win
            property: "y"
            duration: 1200;
            easing.type: Easing.InOutQuad 
            }
        }
}
