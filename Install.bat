@echo off
setlocal EnableDelayedExpansion
chcp 65001 >nul
title ViceCrypt (CryptoTrade Mod) - Installer

echo ====================================================================
echo   ViceCrypt / CryptoTrade Mod (GTA VI / VODKA + ViceHook)
echo   Built-in Multi-App Phone Hub Included (No Extra DLL Needed)
echo   Author: Integer
echo ====================================================================
echo.

set "SRC_DIR=%~dp0files"
if not exist "%SRC_DIR%\CryptoTrade.asi" (
    echo [ERROR] Could not find "%SRC_DIR%\CryptoTrade.asi".
    echo Please run Install.bat from the extracted CryptoTrade-Mod folder.
    echo.
    pause
    exit /b 1
)

set "DEFAULT_VODKA=%LOCALAPPDATA%\VODKA"

:ASK_PATH
echo Enter your VODKA folder path (or drag and drop the folder here):
if exist "%DEFAULT_VODKA%" (
    echo [Tip] Press ENTER to use the detected default path: %DEFAULT_VODKA%
)
echo.
set "USER_PATH="
set /p "USER_PATH=VODKA path: "

if "%USER_PATH%"=="" (
    if exist "%DEFAULT_VODKA%" (
        set "USER_PATH=%DEFAULT_VODKA%"
    ) else (
        echo.
        echo [ERROR] No path entered. Please try again.
        echo.
        goto ASK_PATH
    )
)

set "USER_PATH=%USER_PATH:"=%"
if "%USER_PATH:~-1%"=="\" set "USER_PATH=%USER_PATH:~0,-1%"

if not exist "%USER_PATH%" (
    echo.
    echo [ERROR] The folder "%USER_PATH%" does not exist.
    echo Please check the path and try again.
    echo.
    goto ASK_PATH
)

for %%I in ("%USER_PATH%") do set "LAST_DIR=%%~nxI"
if /i "%LAST_DIR%"=="mods" (
    set "MODS_DIR=%USER_PATH%"
) else (
    set "MODS_DIR=%USER_PATH%\mods"
)

if not exist "%MODS_DIR%" (
    mkdir "%MODS_DIR%" 2>nul
    if errorlevel 1 (
        echo.
        echo [ERROR] Could not create target folder "%MODS_DIR%".
        echo.
        pause
        exit /b 1
    )
)

echo.
echo Target folder: %MODS_DIR%

if not exist "%MODS_DIR%\ViceHook.dll" (
    echo [NOTICE] ViceHook.dll was not found in "%MODS_DIR%".
    echo          CryptoTrade requires ViceHook inside VODKA to load.
    set /p "CONT=Install anyway? (Y/N): "
    if /i not "!CONT!"=="Y" (
        echo Installation cancelled.
        echo.
        goto ASK_PATH
    )
)

echo.
echo Copying CryptoTrade.asi ...
copy /y "%SRC_DIR%\CryptoTrade.asi" "%MODS_DIR%\CryptoTrade.asi" >nul
if errorlevel 1 (
    echo [ERROR] Failed to copy CryptoTrade.asi (is GTA VI currently running?).
    echo Please close the game or unload plugins first, then retry.
    echo.
    pause
    exit /b 1
)

if not exist "%MODS_DIR%\CryptoTrade\assets" (
    mkdir "%MODS_DIR%\CryptoTrade\assets" 2>nul
)
echo Copying custom phone assets ...
copy /y "%SRC_DIR%\CryptoTrade\assets\app_icon.png" "%MODS_DIR%\CryptoTrade\assets\app_icon.png" >nul
copy /y "%SRC_DIR%\CryptoTrade\assets\app_banner.png" "%MODS_DIR%\CryptoTrade\assets\app_banner.png" >nul

if exist "%MODS_DIR%\CryptoTrade.ini" (
    echo.
    echo An existing CryptoTrade.ini was found.
    set /p "OVERWRITE_INI=Overwrite existing CryptoTrade.ini? (Y/N, default=N): "
    if /i "!OVERWRITE_INI!"=="Y" (
        copy /y "%MODS_DIR%\CryptoTrade.ini" "%MODS_DIR%\CryptoTrade.ini.bak" >nul
        copy /y "%SRC_DIR%\CryptoTrade.ini" "%MODS_DIR%\CryptoTrade.ini" >nul
        echo CryptoTrade.ini updated (backup saved as CryptoTrade.ini.bak).
    ) else (
        echo Keeping existing CryptoTrade.ini.
    )
) else (
    copy /y "%SRC_DIR%\CryptoTrade.ini" "%MODS_DIR%\CryptoTrade.ini" >nul
    echo Copying CryptoTrade.ini ...
)

echo.
echo ====================================================================
echo   Installation complete!
echo ====================================================================
echo   Installed files:
echo     %MODS_DIR%\CryptoTrade.asi
echo     %MODS_DIR%\CryptoTrade.ini
echo     %MODS_DIR%\CryptoTrade\assets\app_icon.png
echo     %MODS_DIR%\CryptoTrade\assets\app_banner.png
echo.
echo   In-game:
echo     - Open your in-game smartphone and launch ViceCrypt
echo       (or the "Apps" hub if multiple Integer phone mods are installed)
echo     - Deposit and withdraw directly via your BuckMe bank account
echo     - Market prices update dynamically based on in-game time
echo     - Press INSERT to hot-reload after editing CryptoTrade.ini
echo ====================================================================
echo.
pause
endlocal
