@echo off
rem Genera dist\tenis2contra2.exe (ejecutar en una PC con Windows que tenga Python)
if not exist static\socket.io.min.js (
  echo Falta static\socket.io.min.js: copialo desde la carpeta static de tu juego de tenis.
  pause
  exit /b 1
)
pip install flask flask-socketio simple-websocket pyinstaller
pyinstaller --clean --onefile --name tenis2contra2 --add-data "templates;templates" --add-data "static;static" --hidden-import engineio.async_drivers.threading server.py
echo.
echo Listo: dist\tenis2contra2.exe
pause
