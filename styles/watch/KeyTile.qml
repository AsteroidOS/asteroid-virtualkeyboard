/*
 * Copyright (C) 2026 Vicy-DE <maier_victor@web.de>
 *
 * This program is free software: you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation, either version 3 of the License, or
 * (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the
 * GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program. If not, see <http://www.gnu.org/licenses/>.
 */

import QtQuick
import QtQuick.VirtualKeyboard.Styles
import org.asteroid.controls

// The look which all keys share: a pill with a text or an icon
KeyPanel {
    id: root

    property string text
    property string cornerText
    // An icon of AsteroidOS, or a picture of this style
    property string iconName
    property url picture
    property real iconSize: Math.min(width, height) * 0.78
    property color color: "#1fffffff"
    property color pressedColor: "#73ffffff"
    property real textSize: height * 0.5
    readonly property bool pressed: control !== null && control.pressed

    Rectangle {
        id: tile

        readonly property real gap: Math.max(2, Math.round(root.height * 0.07))

        anchors.centerIn: parent
        width: root.width - gap
        height: root.height - gap
        radius: Math.min(width, height) / 2
        color: root.pressed ? root.pressedColor : root.color
        opacity: root.control && root.control.enabled ? 1 : 0.4

        // Lights up at once and fades like the lists of AsteroidOS
        Behavior on color {
            enabled: !root.pressed
            ColorAnimation { duration: 150; easing.type: Easing.OutQuad }
        }

        Text {
            anchors.fill: parent
            anchors.topMargin: root.cornerText ? parent.height * 0.24 : 0
            visible: text.length > 0
            text: root.text
            color: "white"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            fontSizeMode: Text.HorizontalFit
            minimumPixelSize: 8
            font.pixelSize: root.textSize
        }
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            anchors.top: parent.top
            anchors.topMargin: parent.height * 0.02
            visible: text.length > 0
            text: root.cornerText
            color: "white"
            opacity: 0.7
            font.pixelSize: root.height * 0.25
        }
        Icon {
            anchors.centerIn: parent
            visible: name.length > 0
            width: Math.round(root.iconSize)
            height: width
            name: root.iconName
        }
        Image {
            anchors.centerIn: parent
            visible: source.toString().length > 0
            width: Math.round(root.iconSize)
            height: width
            sourceSize: Qt.size(width, height)
            source: root.picture
        }
    }
}
