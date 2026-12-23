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
import QtQuick.Layouts
import QtQuick.VirtualKeyboard
import QtQuick.VirtualKeyboard.Components
import org.asteroid.utils

// A row of keys which keeps clear of the edge of a round screen
KeyboardRow {
    // Free space at each side, as a part of the keyboard width
    property real inset: 0

    Layout.fillWidth: true
    Layout.fillHeight: true
    Layout.preferredHeight: 139
    Layout.leftMargin: DeviceSpecs.hasRoundScreen && parent ? parent.width * inset : 0
    Layout.rightMargin: Layout.leftMargin
}
