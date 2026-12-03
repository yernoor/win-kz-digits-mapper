# win-kz-digits-mapper

Type English (US) number row characters on Windows while using the Kazakh keyboard layout, similar to Option + number on macOS.

Hold **Right Alt** and press a number row key. Add **Shift** for the symbols.

| Keys | Output (left to right along the row) |
|---|---|
| Right Alt | `` ` 1 2 3 4 5 6 7 8 9 0 - = `` |
| Right Alt + Shift | `~ ! @ # $ % ^ & * ( ) _ +` |

## Install

Run in PowerShell:

```powershell
irm https://raw.githubusercontent.com/yernoor/win-kz-digits-mapper/main/install.ps1 | iex
```

Or `git clone` this repository (or use **Code > Download ZIP**), open PowerShell in that folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

The installer:

- installs [AutoHotkey v2](https://www.autohotkey.com/) with `winget` if it is missing;
- copies `kz-digits.ahk` to `%LOCALAPPDATA%\kz-digits`;
- adds a shortcut to your Startup folder so it runs at login;
- starts it right away.

To update, run the installer again.

### Manual install

Install AutoHotkey v2 and double-click `kz-digits.ahk`. To run it at login, press <kbd>Win</kbd>+<kbd>R</kbd>, enter `shell:startup`, and put a shortcut to the file there.

## Uninstall

1. Right-click the AutoHotkey tray icon for `kz-digits.ahk` and choose **Exit**.
2. Delete `kz-digits.lnk` from `shell:startup`.
3. Delete the `%LOCALAPPDATA%\kz-digits` folder.

AutoHotkey itself can be removed from **Settings > Apps**.

## Limitations

- The mapping applies to every keyboard layout, so it replaces any AltGr symbols other layouts have on the number row.
- It does not work in windows running as administrator unless the script also runs as administrator.
