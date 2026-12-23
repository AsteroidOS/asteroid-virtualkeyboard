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
import QtQuick.VirtualKeyboard.Components

// Large keys for fields which only take a number
KeyboardLayout {
    id: root

    // What the key beside the 0 types, the first one with a normal press
    property var extraKeys: []

    inputMode: InputEngine.InputMode.Numeric
    keyWeight: 100

    Repeater {
        model: ["123", "456", "789"]
        RoundRow {
            required property string modelData
            inset: 0.14
            Repeater {
                model: modelData.split("")
                Key { text: modelData }
            }
        }
    }
    RoundRow {
        inset: 0.14
        Key {
            enabled: root.extraKeys.length > 0
            text: root.extraKeys.length > 0 ? root.extraKeys[0] : ""
            alternativeKeys: root.extraKeys.length > 1 ? root.extraKeys : []
            smallTextVisible: true
        }
        Key { text: "0" }
        BackspaceKey { }
    }
    AcceptRow { }
}
