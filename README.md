# mosaic-controls

QML controls in the Windows Phone 8.1 style, shared by every part of **Mosaic** ([mosaic-shell](https://github.com/mateusseiboth/mosaic-shell), [mosaic-greeter](https://github.com/mateusseiboth/mosaic-greeter) and the built-in apps).

| Pivot | Inputs | Lists | AppBar menu | Message box |
|---|---|---|---|---|
| ![](docs/screenshots/pivot-buttons.png) | ![](docs/screenshots/pivot-input.png) | ![](docs/screenshots/pivot-lists.png) | ![](docs/screenshots/appbar-open.png) | ![](docs/screenshots/messagebox.png) |

## What's in it

`import Mosaic.Controls`

| Control | Notes |
|---|---|
| `Theme` | Dark and light theme brushes, the 20 classic accent colours (both shared by all apps via `~/.config/mosaic/theme.ini`), type ramp and margins from the phone design guidelines scaled to a 432 px logical width |
| `Pivot`, `PivotItem` | Small-caps title, big header strip; swipes and wraps around, headers rotate along |
| `PageStack`, `Page` | Navigation with turnstile transitions; Back pops, and quits from the first page |
| `AppBar`, `AppBarButton`, `AppBarMenuItem` | Round buttons and "…"; slides open with labels and menu, dims the page |
| `Tilt` | The press effect: leans away from the finger, sinks at the centre |
| `ListPicker` | The phone's list picker: header and a box with the choice; up to five choices unroll in place, longer lists open full screen with the turnstile |
| `DatePicker`, `TimePicker`, `PickerColumn`, `PickerField` | Full-screen date and time pickers with looping columns of squares (24 h, or 12 h with AM/PM by locale), and the form field that opens them |
| `Button`, `ToggleSwitch`, `CheckBox`, `RadioButton`, `Slider`, `ProgressBar` (incl. running dots), `TextBox`, `ListItem`, `MessageBox`, `Label`, `Icon` | |

Metrics follow the Windows Phone 8 guidelines (480 px wide) multiplied by 0.9.

## Trying it

No build needed:

```sh
qml -I qml examples/Gallery.qml       # /usr/lib64/qt6/bin/qml on Fedora, /usr/lib/qt6/bin/qml on Arch
```

Other projects find the module through an import path; mosaic-shell and mosaic-greeter look in `../mosaic-controls/qml`, then `/usr/share/mosaic/qml`.

## Light theme

`background=light` in the `[theme]` section of `~/.config/mosaic/theme.ini` (Configurações > Personalização > Cores writes it) switches every app to the phone's light theme; running apps pick it up within two seconds, like the accent. `Theme.light` tells which one is on, and the brushes follow the Windows Phone 8 values:

| Brush | Light | Dark |
|---|---|---|
| `background` | `#FFFFFF` | `#000000` |
| `foreground` | `#DE000000` | `#FFFFFF` |
| `subtle` | `#66000000` | `#99FFFFFF` |
| `disabled` | `#4D000000` | `#66FFFFFF` |
| `chrome` (AppBar, message box) | `#DDDDDD` | `#1F1F1F` |
| `chromeLight` | `#CCCCCC` | `#333333` |
| `border` | `#99000000` | `#BFBFBF` |
| `textBox` / `textBoxFocused` / `textBoxText` | `#26000000` / `#FFFFFF` / `#000000` | `#BFBFBF` / `#FFFFFF` / `#000000` |

`high_contrast=true` in the same file (Configurações > Facilidade de acesso > Alto contraste) turns `Theme.highContrast` on: black background, white text, subtle text and borders, black chrome with a white edge; it wins over the light theme.

`Icon` draws in `Theme.foreground` by default; glyphs on the accent colour (tiles, list squares, filled buttons) pass `color: "#ffffff"` so they stay white in both themes. Colours with alpha are written into the SVG as `fill-opacity`. `Button` takes `foreground` and `pressedText` for buttons drawn over the accent.

`AppBar` picks its glyph colour from its own `color` (`Theme.contrastOn`): a viewer that keeps a dark bar over a photo, video or the camera (`color: "#cc000000"`) gets white glyphs in the light theme too.

## Accessibility

Controls expose roles and names to screen readers (the Narrador uses Orca over AT-SPI): buttons by their text, check boxes, radio buttons and toggle switches with their checked state, list items by title and subtitle, app bar buttons and menu items by their labels.

## Tests

```sh
tests/run.sh        # qmltestrunner, offscreen; needs the QtTest QML module
```

## Icons and fonts

`qml/Mosaic/Controls/icons/` holds a subset of [Fluent UI System Icons](https://github.com/microsoft/fluentui-system-icons) (MIT, see the LICENSE file there), recoloured white (`Icon` tints them). Text uses [Selawik](https://github.com/microsoft/Selawik), bundled in `qml/Mosaic/Controls/fonts/` (SIL Open Font License 1.1, see the LICENSE.txt there; Segoe UI metrics) and loaded by `Theme`. No proprietary Microsoft fonts, icons or sounds are included.

## Not affiliated with Microsoft

Independent project inspired by the Windows Phone design; not affiliated with or endorsed by Microsoft. Windows and Windows Phone are trademarks of Microsoft Corporation.

## License

GPL-3.0-or-later, except the icons (MIT). See [LICENSE](LICENSE).
