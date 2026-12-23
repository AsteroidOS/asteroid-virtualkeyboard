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

KeyboardLayout {
    id: root

    property var rows: ["", "", ""]
    // On the key which changes to the other page
    property string pageText

    signal otherPage()

    keyWeight: 100

    RoundRow {
        inset: 0.035
        Repeater {
            model: root.rows[0].split("")
            Key { text: modelData }
        }
    }
    RoundRow {
        inset: 0.02
        Repeater {
            model: root.rows[1].split("")
            Key { text: modelData }
        }
    }
    RoundRow {
        inset: 0.035
        Key {
            weight: 120
            displayText: root.pageText
            functionKey: true
            highlighted: true
            onClicked: root.otherPage()
        }
        Repeater {
            model: root.rows[2].split("")
            Key { text: modelData }
        }
        BackspaceKey {
            weight: 120
        }
    }
    BottomRow {
        modeText: "ABC"
    }
    AcceptRow { }
}
