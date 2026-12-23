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

// Three rows of letters. A long press on the first row types the digits, so
// a Wi-Fi key does not need a change to the symbols for every digit.
KeyboardLayout {
    id: root

    // The letters of the three rows
    property var rows: ["", "", ""]
    // More characters for a long press, for example ({"e": "éè"})
    property var alternatives: ({})

    inputMode: InputEngine.InputMode.Latin
    keyWeight: 100

    function alternativesOf(letter, digit) {
        var more = (digit + (alternatives[letter] || "")).split("")
        return more.length > 0 ? [letter].concat(more) : []
    }

    RoundRow {
        inset: 0.035
        smallTextVisible: true
        Repeater {
            model: root.rows[0].split("")
            Key {
                text: modelData
                alternativeKeys: root.alternativesOf(modelData, String((index + 1) % 10))
            }
        }
    }
    RoundRow {
        inset: root.rows[1].length > 9 ? 0.005 : 0.02
        Repeater {
            model: root.rows[1].split("")
            Key {
                text: modelData
                alternativeKeys: root.alternativesOf(modelData, "")
            }
        }
    }
    RoundRow {
        inset: 0.035
        ShiftKey {
            weight: 120
        }
        Repeater {
            model: root.rows[2].split("")
            Key {
                text: modelData
                alternativeKeys: root.alternativesOf(modelData, "")
            }
        }
        BackspaceKey {
            weight: 120
        }
    }
    BottomRow {
        modeText: "?123"
    }
    AcceptRow { }
}
