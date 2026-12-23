# asteroid-virtualkeyboard
Qt virtual on-screen keyboard for AsteroidOS, made for small round screens.

![Letters](doc/main.png) ![Long press](doc/hold.png) ![Symbols](doc/sym1.png) ![Numbers](doc/digits.png)

- It looks like the rest of AsteroidOS: the background of the app goes on behind the keys, in the colors of that app, and the icons are the ones of AsteroidOS.
- The rows of keys follow the edge of the round screen, and the accept key sits at the bottom where no row fits.
- The pressed key is shown above the finger.
- A long press on the first row types the digits, a long press on other keys offers accents.
- All characters a Wi-Fi key may have are on the two pages of symbols.
- Number fields get a pad with large keys, address fields get `/` and a long press on `.` for `.com`.
- English (QWERTY), German (QWERTZ) and French (AZERTY) are included. Other languages get the English layout.

It consists of a style, called "watch", and of layouts which fit to it. Both are chosen with the environment:
```
export QT_VIRTUALKEYBOARD_STYLE=watch
export QT_VIRTUALKEYBOARD_LAYOUT_PATH=/usr/share/asteroid-virtualkeyboard/layouts
```
Then anchor an `InputPanel` to the left, right and bottom edge of the screen. It covers the lower 72 % of it, so a text field in the upper quarter stays visible. See [example.qml](example.qml).

## Adding a language
Create a directory with the name of the locale in `layouts`, copy the empty `*.fallback` files from `layouts/en_GB`, and add a `main.qml` with the letters of the three rows:
```qml
import "../../components"

LetterLayout {
    rows: ["qwertyuiop", "asdfghjkl", "zxcvbnm"]
    // More characters for a long press
    alternatives: ({ "e": "éèêë" })
}
```
