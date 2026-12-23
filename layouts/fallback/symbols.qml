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
import "../../components"

KeyboardLayoutLoader {
    id: root

    property bool secondPage
    onVisibleChanged: if (!visible) secondPage = false

    sourceComponent: secondPage ? page2 : page1

    Component {
        id: page1
        SymbolPage {
            rows: ["1234567890", "@#&_-+()/", "*\"':;!?"]
            pageText: "1/2"
            onOtherPage: root.secondPage = true
        }
    }
    Component {
        id: page2
        SymbolPage {
            rows: ["~`|\\^={}[]", "$€£¥%<>§°", "«»„“…¿¡"]
            pageText: "2/2"
            onOtherPage: root.secondPage = false
        }
    }
}
