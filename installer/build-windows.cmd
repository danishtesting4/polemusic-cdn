@echo off
setlocal
cd /d "%~dp0"
python -m pip install --upgrade pywebview pyinstaller
python -m PyInstaller --noconfirm --clean --onefile --windowed ^
  --name PoleMusic-Installer ^
  --icon circle_app_icon.ico ^
  --add-data "circle_app_icon.ico;." ^
  PoleMusicInstaller.py
echo.
echo Built: dist\PoleMusic-Installer.exe
