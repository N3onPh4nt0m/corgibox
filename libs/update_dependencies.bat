@echo off
REM Скрипт для обновления зависимостей до последних версий на GitHub (Windows)

setlocal enabledelayedexpansion

cd /d "%~dp0\.."

echo Обновление зависимостей до последних версий...
echo.

REM Обновление sing-box
if not exist "sing-box" (
    echo Клонирование sing-box...
    git clone https://github.com/MatsuriDayo/sing-box.git
)
cd sing-box
git fetch origin
REM Определяем ветку по умолчанию (пробуем main, затем master)
for /f "tokens=*" %%i in ('git rev-parse --verify origin/main 2^>nul') do set LATEST_COMMIT=%%i
if "!LATEST_COMMIT!"=="" (
    for /f "tokens=*" %%i in ('git rev-parse origin/master') do set LATEST_COMMIT=%%i
    set BRANCH=master
) else (
    set BRANCH=main
)
echo Последний коммит sing-box (!BRANCH!): !LATEST_COMMIT!
git checkout !LATEST_COMMIT!
cd ..

REM Обновление sing-quic
if not exist "sing-quic" (
    echo Клонирование sing-quic...
    git clone https://github.com/MatsuriDayo/sing-quic.git
)
cd sing-quic
git fetch origin
REM Определяем ветку по умолчанию (пробуем main, затем master)
for /f "tokens=*" %%i in ('git rev-parse --verify origin/main 2^>nul') do set LATEST_COMMIT=%%i
if "!LATEST_COMMIT!"=="" (
    for /f "tokens=*" %%i in ('git rev-parse origin/master') do set LATEST_COMMIT=%%i
    set BRANCH=master
) else (
    set BRANCH=main
)
echo Последний коммит sing-quic (!BRANCH!): !LATEST_COMMIT!
git checkout !LATEST_COMMIT!
cd ..

REM Обновление libneko
if not exist "libneko" (
    echo Клонирование libneko...
    git clone https://github.com/MatsuriDayo/libneko.git
)
cd libneko
git fetch origin
REM Определяем ветку по умолчанию (пробуем main, затем master)
for /f "tokens=*" %%i in ('git rev-parse --verify origin/main 2^>nul') do set LATEST_COMMIT=%%i
if "!LATEST_COMMIT!"=="" (
    for /f "tokens=*" %%i in ('git rev-parse origin/master') do set LATEST_COMMIT=%%i
    set BRANCH=master
) else (
    set BRANCH=main
)
echo Последний коммит libneko (!BRANCH!): !LATEST_COMMIT!
git checkout !LATEST_COMMIT!
cd ..

cd libs

echo.
echo Зависимости обновлены. Не забудьте обновить COMMIT_* в libs/get_source_env.sh с новыми хэшами!
pause

