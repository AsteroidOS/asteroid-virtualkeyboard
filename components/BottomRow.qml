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

// Space and what goes with it
RoundRow {
    id: row

    property alias modeText: modeKey.displayText
    readonly property bool url: InputContext.inputMethodHints & Qt.ImhUrlCharactersOnly

    inset: 0.09

    SymbolModeKey {
        id: modeKey
        weight: 150
    }
    Key {
        text: row.url ? "/" : ","
        alternativeKeys: row.url ? ["/", ":", "-", "_", "?", "="] : [",", ";", ":", "-", "_"]
        smallTextVisible: false
    }
    SpaceKey {
        weight: 330
    }
    Key {
        text: "."
        alternativeKeys: row.url ? [".", ".com", ".org", ".net", ".de"] : [".", "!", "?", "@", "/"]
        smallTextVisible: false
    }
    HideKeyboardKey {
        weight: 150
    }
}
