/*
 * Copyright (C) 2022 - Ed Beroset <beroset@ieee.org>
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

/*
 * This is a simple QML example to show how to use asteroid-virtualkeyboard
 */

import QtQuick
import QtQuick.VirtualKeyboard
import org.asteroid.controls

Item {
    TextField {
        id: field
        anchors.horizontalCenter: parent.horizontalCenter
        y: Dims.h(13)
        width: Dims.w(70)
        //% "Location Name"
        previewText: qsTrId("id-location-name-field")
        enterKeyAction: EnterKeyAction.Done
        onEnterKeyClicked: Qt.inputMethod.hide()
    }

    InputPanel {
        anchors {
            left: parent.left
            right: parent.right
            bottom: parent.bottom
        }
        visible: active
    }
}
