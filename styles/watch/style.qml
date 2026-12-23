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
import QtQuick.VirtualKeyboard
import QtQuick.VirtualKeyboard.Styles
import org.asteroid.controls

// Made to fill the lower 72 % of a watch screen: anchor the InputPanel to the
// left, right and bottom edge. The text field fits above it.
KeyboardStyle {
    id: watchStyle

    // Dark with a white ring, so that it also stands out from a white text field
    readonly property color popupColor: "#1c1d1f"
    readonly property real ringWidth: Math.max(2, Math.round(7 * unit))
    readonly property color accentColor: "white"
    readonly property real unit: keyboardHeight / keyboardDesignHeight

    keyboardDesignWidth: 1000
    keyboardDesignHeight: 720
    keyboardRelativeBottomMargin: 0.027

    // The background of the app goes on behind the keys, a bit darker. It
    // stands still, because an animated one would draw all the time.
    keyboardBackground: Item {
        id: background

        // Takes the colors of the app around the keyboard. They do not tell
        // when they change, so look each time the keyboard opens.
        function matchApp() {
            var item = background.parent
            while (item && (item.centerColor === undefined || item.outerColor === undefined))
                item = item.parent
            if (item) {
                mesh.centerColor = item.centerColor
                mesh.outerColor = item.outerColor
            }
        }

        Component.onCompleted: matchApp()
        Connections {
            target: Qt.inputMethod
            function onVisibleChanged() {
                if (Qt.inputMethod.visible)
                    background.matchApp()
            }
        }

        clip: true

        FlatMesh {
            id: mesh
            anchors.left: parent.left
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            height: width
            animated: false
            centerColor: "#4a4a4a"
            outerColor: "#0a0a0a"
        }
        Rectangle {
            anchors.fill: parent
            color: "#59000000"
        }
    }

    keyPanel: KeyTile {
        text: control ? (control.uppercased ? control.displayText.toUpperCase() : control.displayText) : ""
        cornerText: control && control.smallTextVisible ? control.smallText : ""
        color: control && control.functionKey ? "transparent" : "#1fffffff"
        textSize: height * (control && control.functionKey ? 0.36 : 0.5)
    }
    backspaceKeyPanel: KeyTile {
        iconName: "ios-backspace-outline"
        color: "transparent"
    }
    shiftKeyPanel: KeyTile {
        picture: InputContext.capsLockActive ? "images/capslock.svg"
                                             : InputContext.shiftActive ? "images/shift-on.svg" : "images/shift.svg"
        color: "transparent"
    }
    symbolKeyPanel: KeyTile {
        text: control ? control.displayText : ""
        textSize: height * 0.36
        color: "transparent"
    }
    modeKeyPanel: symbolKeyPanel
    spaceKeyPanel: KeyTile { }
    hideKeyPanel: KeyTile {
        iconName: "ios-arrow-down"
        iconSize: height * 0.6
        color: "transparent"
    }
    languageKeyPanel: KeyTile {
        iconName: "ios-globe-outline"
        color: "transparent"
    }
    handwritingKeyPanel: KeyTile {
        iconName: "ios-create-outline"
        color: "transparent"
    }
    // The round button at the bottom which accepts in all apps
    enterKeyPanel: KeyPanel {
        id: enterKey

        readonly property int action: control ? control.actionId : EnterKeyAction.None
        readonly property string label: control && action !== EnterKeyAction.None ? control.displayText : ""

        Rectangle {
            anchors.centerIn: parent
            width: enterKey.label ? parent.width * 0.9 : height
            height: parent.height * 0.9
            radius: height / 2
            color: enterKey.control && enterKey.control.pressed ? "#73ffffff" : "transparent"
            Behavior on color { ColorAnimation { duration: 150 } }
        }
        Item {
            anchors.fill: parent
            opacity: enterKey.control && enterKey.control.enabled ? 1 : 0.4

            Icon {
                id: ring
                anchors.centerIn: parent
                visible: !enterKey.label
                width: Math.round(parent.height * 1.1)
                height: width
                name: sign.name ? "ios-circle-outline" : "ios-checkmark-circle-outline"
            }
            Icon {
                id: sign
                anchors.centerIn: parent
                visible: !enterKey.label
                width: Math.round(parent.height * 0.5)
                height: width
                name: {
                    switch (enterKey.action) {
                    case EnterKeyAction.None:
                        return "ios-return-left"
                    case EnterKeyAction.Search:
                        return "ios-search-outline"
                    case EnterKeyAction.Next:
                        return "ios-arrow-forward"
                    default:
                        return ""
                    }
                }
            }
            Rectangle {
                anchors.centerIn: parent
                visible: enterKey.label.length > 0
                width: parent.width * 0.9
                height: parent.height * 0.8
                radius: height / 2
                color: "transparent"
                border.color: "white"
                border.width: watchStyle.ringWidth
                Text {
                    anchors.fill: parent
                    anchors.margins: parent.height * 0.2
                    text: enterKey.label
                    color: "white"
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    fontSizeMode: Text.HorizontalFit
                    minimumPixelSize: 8
                    font.pixelSize: parent.height * 0.5
                }
            }
        }
    }

    // The pressed key, above the finger and inside of the circle
    characterPreviewMargin: 0
    characterPreviewDelegate: Item {
        id: preview

        property string text

        readonly property Item bubble: parent ? parent.parent : null
        readonly property real screenRadius: bubble && bubble.parent ? bubble.parent.width / 2 : 0
        // From the middle of the screen, whose bottom is that of the keyboard
        readonly property real distanceY: bubble && bubble.parent
                ? Math.abs(bubble.y + tile.y - (bubble.parent.height - screenRadius)) : 0
        readonly property real reach: Math.sqrt(Math.max(0, screenRadius * screenRadius - distanceY * distanceY))
                                      - tile.width / 2
        readonly property real middle: bubble ? bubble.x + bubble.width / 2 : 0

        Rectangle {
            id: tile
            width: height
            height: parent.height * 1.1
            y: -parent.height * 0.1
            x: Math.max(preview.screenRadius - preview.reach,
                        Math.min(preview.screenRadius + preview.reach, preview.middle))
               - (preview.bubble ? preview.bubble.x : 0) - width / 2
            radius: width / 2
            color: watchStyle.popupColor
            border.color: "white"
            border.width: watchStyle.ringWidth
            Text {
                anchors.centerIn: parent
                text: preview.text
                color: "white"
                font.pixelSize: parent.height * 0.62
            }
        }
    }

    alternateKeysListItemWidth: 85 * unit
    alternateKeysListItemHeight: 130 * unit
    alternateKeysListBottomMargin: 6 * unit
    alternateKeysListLeftMargin: 160 * unit
    alternateKeysListRightMargin: 160 * unit
    alternateKeysListDelegate: Item {
        id: alternateKey
        width: watchStyle.alternateKeysListItemWidth
        height: watchStyle.alternateKeysListItemHeight
        Text {
            anchors.fill: parent
            text: model.text
            color: alternateKey.ListView.isCurrentItem ? watchStyle.popupColor : "white"
            horizontalAlignment: Text.AlignHCenter
            verticalAlignment: Text.AlignVCenter
            fontSizeMode: Text.HorizontalFit
            minimumPixelSize: 8
            font.pixelSize: parent.height * 0.52
        }
    }
    alternateKeysListHighlight: Rectangle {
        radius: Math.min(width, height) / 2
        color: "white"
    }
    alternateKeysListBackground: Rectangle {
        // Around the highlight of the list
        anchors.fill: parent
        anchors.margins: -2 * watchStyle.ringWidth
        radius: height / 2
        color: watchStyle.popupColor
        border.color: "white"
        border.width: watchStyle.ringWidth
    }

    selectionListHeight: 90 * unit
    selectionListBackground: Rectangle {
        color: "black"
    }
    selectionListDelegate: SelectionListItem {
        id: candidate
        width: candidateText.width + 60 * watchStyle.unit
        Text {
            id: candidateText
            anchors.centerIn: parent
            text: display
            color: "white"
            opacity: candidate.ListView.isCurrentItem ? 1 : 0.7
            font.pixelSize: 56 * watchStyle.unit
        }
    }

    selectionHandle: Rectangle {
        width: 44 * watchStyle.unit
        height: width
        radius: width / 2
        color: watchStyle.accentColor
    }

    fullScreenInputContainerBackground: Rectangle {
        color: "black"
    }
    fullScreenInputBackground: Rectangle {
        color: "#26ffffff"
        radius: 24 * watchStyle.unit
    }
    fullScreenInputMargins: 12 * unit
    fullScreenInputPadding: 20 * unit
    fullScreenInputCursor: Rectangle {
        width: 3
        color: watchStyle.accentColor
        visible: parent.blinkStatus
    }
    fullScreenInputFont.pixelSize: 75 * unit
    fullScreenInputColor: "white"

    traceInputKeyPanelDelegate: TraceInputKeyPanel {
        traceMargins: 10 * watchStyle.unit
        Rectangle {
            anchors.fill: parent
            radius: 40 * watchStyle.unit
            color: "#26ffffff"
        }
    }
    traceCanvasDelegate: TraceCanvas {
        onAvailableChanged: {
            if (!available)
                return
            var ctx = getContext("2d")
            ctx.lineWidth = Math.max(1, 9 * watchStyle.unit)
            ctx.lineCap = "round"
            ctx.strokeStyle = Qt.rgba(1, 1, 1)
            ctx.fillStyle = ctx.strokeStyle
        }
        autoDestroyDelay: 800
        onTraceChanged: if (trace === null) opacity = 0
        Behavior on opacity { PropertyAnimation { easing.type: Easing.OutCubic; duration: 150 } }
    }
}
