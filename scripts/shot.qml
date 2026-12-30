import QtQuick

// Usage: qml6 shot.qml -- <Splash.qml> <output.png>
Window {
    readonly property var args: Qt.application.arguments.slice(-2)

    width: 1920
    height: 1200
    visible: true

    Loader {
        id: splash
        anchors.fill: parent
        source: "file://" + args[0]
        onLoaded: item.stage = 6
    }
    Timer {
        interval: 1800 // past the longest animation
        running: true
        onTriggered: splash.item.grabToImage(result => {
            result.saveToFile(args[1]);
            Qt.quit();
        })
    }
}
