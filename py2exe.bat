@echo off
:: Name des Python-Skripts
set SCRIPT_NAME=pdf_watermark.py

:: Name der EXE-Datei
set EXE_NAME=pdf_watermark

:: Pfad zur Icon-Datei
set ICON_PATH=icon.ico

:: Prüfen, ob PyInstaller installiert ist
pyinstaller --version >nul 2>&1
if %errorlevel% neq 0 (
    echo PyInstaller ist nicht installiert. Installiere es mit "pip install pyinstaller".
    exit /b 1
)

:: Prüfen, ob die Icon-Datei existiert
if not exist %ICON_PATH% (
    echo Icon-Datei "%ICON_PATH%" nicht gefunden. Bitte füge eine Datei namens "icon.ico" hinzu.
    exit /b 1
)

:: Prüfen, ob das Python-Skript existiert
if not exist %SCRIPT_NAME% (
    echo Python-Skript "%SCRIPT_NAME%" nicht gefunden. Stelle sicher, dass es sich im selben Verzeichnis wie diese Batch-Datei befindet.
    exit /b 1
)

:: Installiere fehlende Abhängigkeiten, falls erforderlich
pip install pywinauto comtypes >nul 2>&1
if %errorlevel% neq 0 (
    echo Fehler beim Installieren der Abhängigkeiten. Bitte prüfe deine Python-Installation.
    exit /b 1
)

:: Erstelle EXE mit PyInstaller
echo Erstelle EXE für %SCRIPT_NAME%...
pyinstaller --onefile --noconsole --icon=%ICON_PATH% --hidden-import comtypes.stream --hidden-import comtypes.gen --name %EXE_NAME% %SCRIPT_NAME%

:: Überprüfen, ob der Build erfolgreich war
if exist dist\%EXE_NAME%.exe (
    echo Build erfolgreich! Die EXE-Datei befindet sich im Ordner "dist".
    exit /b 0
) else (
    echo Build fehlgeschlagen. Überprüfe die Fehlermeldungen oben.
    exit /b 1
)


timeout -t 15