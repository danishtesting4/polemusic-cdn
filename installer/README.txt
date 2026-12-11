PoleMusic Installer source

Files:
- PoleMusicInstaller.py   (installer backend + embedded UI)
- installer_ui.html       (UI source; also embedded in the .py as base64)
- circle_app_icon.ico/png (app icon)

Build on Windows (PowerShell/cmd):
  pip install pywebview pyinstaller
  pyinstaller --noconfirm --clean --onefile --windowed --name PoleMusic-Installer --icon circle_app_icon.ico --add-data "circle_app_icon.ico;." PoleMusicInstaller.py

Or run:
  build-windows.cmd

Notes:
- Requires Edge WebView2 Runtime on the target machine (standard on Windows 10/11).
- The installer downloads the latest Windows build from https://polemusic.cc.cd/api/latest.
- Install mode creates shortcuts (optional) and registers an uninstaller in HKCU.
- "Try without installing" runs a portable trial copy.
