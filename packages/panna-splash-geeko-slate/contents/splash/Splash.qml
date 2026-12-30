/*
    SPDX-FileCopyrightText: 2026 dangz0
    SPDX-License-Identifier: GPL-3.0-or-later
*/

import QtQuick
import org.kde.kirigami as Kirigami

Rectangle {
    id: root

    // Set by KSplash, from 1 up to 6 when the desktop is ready.
    property int stage

    readonly property bool animated: Kirigami.Units.longDuration > 1
    readonly property color ink: "#f0f0f0"
    readonly property color slate: "#536578"
    readonly property real progress: Math.min(Math.max(stage, 0) / 6, 1)

    color: "#3f7d79"

    // The login screen's backdrop, blurred and darkened the way Breeze does it,
    // so the splash starts where the login screen ended.
    Image {
        anchors.fill: parent
        source: "images/blurred.jpg"
        fillMode: Image.PreserveAspectCrop
    }

    // The same backdrop in focus. It clears as Plasma loads.
    Image {
        anchors.fill: parent
        source: "images/focus.jpg"
        fillMode: Image.PreserveAspectCrop
        opacity: root.progress
        Behavior on opacity {
            enabled: root.animated
            NumberAnimation { duration: 900; easing.type: Easing.InOutQuad }
        }
    }

    // Xen slate over the towers, which brings the teal towards the desktop's colors.
    Rectangle {
        anchors.fill: parent
        color: root.slate
        opacity: 0.45 * root.progress
        Behavior on opacity {
            enabled: root.animated
            NumberAnimation { duration: 900; easing.type: Easing.InOutQuad }
        }
    }

    Item {
        id: content
        anchors.centerIn: parent
        width: Kirigami.Units.gridUnit * 10
        height: logo.height + Kirigami.Units.gridUnit * 2.5
        opacity: root.animated ? 0 : 1

        OpacityAnimator on opacity {
            running: root.animated
            from: 0; to: 1
            duration: 700
            easing.type: Easing.OutCubic
        }

        Image {
            id: logo
            anchors.horizontalCenter: parent.horizontalCenter
            width: Kirigami.Units.gridUnit * 6
            height: width
            source: "images/logo.svg"
            sourceSize: Qt.size(width * Screen.devicePixelRatio, height * Screen.devicePixelRatio)

            ScaleAnimator on scale {
                running: root.animated
                from: 0.9; to: 1
                duration: 900
                easing.type: Easing.OutCubic
            }
        }

        Rectangle {
            id: track
            anchors.bottom: parent.bottom
            width: parent.width
            height: 3
            radius: 1.5
            color: Qt.alpha(root.ink, 0.25)
            clip: true

            Rectangle {
                width: parent.width * root.progress
                height: parent.height
                radius: parent.radius
                color: root.ink
                Behavior on width {
                    enabled: root.animated
                    NumberAnimation { duration: 600; easing.type: Easing.OutCubic }
                }
            }

            // A passing light, so the line still moves if a stage takes long.
            Rectangle {
                id: glint
                width: parent.width * 0.35
                height: parent.height
                visible: root.animated
                gradient: Gradient {
                    orientation: Gradient.Horizontal
                    GradientStop { position: 0; color: "#00ffffff" }
                    GradientStop { position: 0.5; color: "#b3ffffff" }
                    GradientStop { position: 1; color: "#00ffffff" }
                }
                XAnimator on x {
                    running: root.animated
                    from: -glint.width
                    to: track.width
                    duration: 1600
                    loops: Animation.Infinite
                    easing.type: Easing.InOutSine
                }
            }
        }
    }
}
