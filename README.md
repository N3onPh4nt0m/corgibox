# CorgiBox

[English](#english) | [Русский](#русский)

---

## English

### Overview

**CorgiBox** is a Qt-based cross-platform GUI proxy configuration manager with **sing-box** as the backend. This project is based on the original **nekoray** project with numerous modifications and improvements.

**Version:** 1.0.2  
**Backend:** sing-box 1.8.0  
**Qt:** 6.10.1

### Features

- **Proxy Protocols:**
  - SOCKS (4/4a/5)
  - HTTP(S)
  - Shadowsocks
  - VMess
  - VLESS
  - Trojan
  - TUIC (sing-box)
  - NaïveProxy (Custom Core)
  - Hysteria2 (Custom Core or sing-box)
  - Custom Outbound
  - Custom Config

- **Subscription Support:**
  - Raw formats (Shadowsocks, Clash, v2rayN, etc.)
  - Automatic subscription updates (configurable)

- **Platform Support:**
  - Windows (x64)

### Build Requirements

- **Qt 6.10.1** with MinGW 13.1.0 64-bit
- **Go 1.19+** (for building core component)
- **CMake 3.20+**
- **MinGW-w64** (included with Qt)
- **Git** (for cloning)

### Quick Start

#### Option 1: Automated Build (Recommended)

```powershell
# 1. Build Go core component
cd libs
$env:GOOS="windows"
$env:GOARCH="amd64"
bash build_go.sh

# 2. Configure CMake
cd ..
cmake -S . -B build\Desktop_Qt_6_10_1_MinGW_64_bit-Release `
  -G "MinGW Makefiles" `
  -DCMAKE_BUILD_TYPE=Release

# 3. Build Qt application
cd build\Desktop_Qt_6_10_1_MinGW_64_bit-Release
mingw32-make.exe -j4

# 4. Deploy
cd ..\..
.\deploy_app.ps1
```

#### Option 2: Qt Creator (GUI)

1. Open `CorgiBox.pro` in Qt Creator
2. Select **Desktop Qt 6.10.1 MinGW 64-bit** kit
3. Build → Build Project
4. Run `.\deploy_app.ps1` to create deploy package

### Detailed Build Instructions

#### Step 1: Build Go Core Component

The Go core (`corgibox_core.exe`) must be built first:

```bash
# Windows (Git Bash or WSL)
cd libs
export GOOS=windows
export GOARCH=amd64
source env_deploy.sh
bash build_go.sh
```

**Output:** `deployment/windows64/corgibox_core.exe`

#### Step 2: Configure CMake

```powershell
cmake -S . -B build\Desktop_Qt_6_10_1_MinGW_64_bit-Release `
  -G "MinGW Makefiles" `
  -DCMAKE_BUILD_TYPE=Release `
  -DCMAKE_PREFIX_PATH="libs/deps/built;C:/Qt/6.10.1/mingw_64"
```

**Note:** Adjust `CMAKE_PREFIX_PATH` to match your Qt installation path.

#### Step 3: Build Qt Application

```powershell
cd build\Desktop_Qt_6_10_1_MinGW_64_bit-Release
mingw32-make.exe -j4
```

#### Step 4: Deploy Application

```powershell
cd ..\..
.\deploy_app.ps1
```

The `deploy_app.ps1` script will:
- Copy `corgibox.exe` to `deploy/` directory
- Copy `corgibox_core.exe` from `deployment/windows64/`
- Copy all Qt dependencies using `windeployqt`
- Copy additional configuration files

**Result:** Complete application in `deploy/` directory

### Running the Application

```powershell
cd deploy
.\corgibox.exe
```

### Project Structure

```
CorgiBox/
├── build/              # Build artifacts (temporary, not in release)
├── deploy/             # Final distributable package (created after build)
├── deployment/         # Pre-built binaries (corgibox_core.exe)
├── go/                 # Go source code (nekobox_core)
│   ├── cmd/
│   │   └── nekobox_core/   # Main core application
│   └── ...
├── libs/               # Build scripts and dependencies
│   ├── build_go.sh     # Go core build script
│   └── deps/           # Dependencies (if built locally)
├── main/               # Main application code
├── res/                # Qt resources (icons, styles, etc.)
├── sing-box/           # sing-box library source
├── ui/                 # Qt UI source code
└── CMakeLists.txt      # CMake build configuration
```

### Differences from Original Project

This project includes many modifications from the original `nekoray`:

- **Removed:** Traffic statistics and display
- **Removed:** Speed testing functionality
- **Removed:** Group archiving
- **Removed:** Click on "Mixed" to open settings
- **Modified:** UI element positions (Mixed label moved to top bar)
- **Modified:** Routing preset "Bypass LAN and China" → "Bypass LAN" (removed Chinese geoip)
- **Modified:** Column width management (always enabled)
- **Modified:** Tray icon logic (green=running, yellow=connecting, red=not working)
- **Fixed:** Application exit process (better cleanup)
- **Fixed:** Theme application on startup

### Credits

**Core:**
- [SagerNet/sing-box](https://github.com/SagerNet/sing-box)

**GUI (Original):**
- [nekoray](https://github.com/MatsuriDayo/nekoray)

**Libraries:**
- [Qt](https://www.qt.io/)
- [protobuf](https://github.com/protocolbuffers/protobuf)
- [yaml-cpp](https://github.com/jbeder/yaml-cpp)

---

## Русский

### Обзор

**CorgiBox** — это кроссплатформенный менеджер конфигурации прокси-серверов на базе Qt с бэкендом **sing-box**. Проект основан на оригинальном проекте **nekoray** с многочисленными модификациями и улучшениями.

**Версия:** 1.0.2  
**Бэкенд:** sing-box 1.8.0  
**Qt:** 6.10.1

### Возможности

- **Протоколы прокси:**
  - SOCKS (4/4a/5)
  - HTTP(S)
  - Shadowsocks
  - VMess
  - VLESS
  - Trojan
  - TUIC (sing-box)
  - NaïveProxy (пользовательское ядро)
  - Hysteria2 (пользовательское ядро или sing-box)
  - Пользовательский исходящий прокси
  - Пользовательская конфигурация

- **Поддержка подписок:**
  - Raw форматы (Shadowsocks, Clash, v2rayN и т.д.)
  - Автоматическое обновление подписок (настраивается)

- **Поддерживаемые платформы:**
  - Windows (x64)

### Требования для сборки

- **Qt 6.10.1** с MinGW 13.1.0 64-bit
- **Go 1.19+** (для сборки компонента ядра)
- **CMake 3.20+**
- **MinGW-w64** (входит в состав Qt)
- **Git** (для клонирования)

### Быстрый старт

#### Вариант 1: Автоматическая сборка (Рекомендуется)

```powershell
# 1. Сборка Go компонента ядра
cd libs
$env:GOOS="windows"
$env:GOARCH="amd64"
bash build_go.sh

# 2. Конфигурация CMake
cd ..
cmake -S . -B build\Desktop_Qt_6_10_1_MinGW_64_bit-Release `
  -G "MinGW Makefiles" `
  -DCMAKE_BUILD_TYPE=Release

# 3. Сборка Qt приложения
cd build\Desktop_Qt_6_10_1_MinGW_64_bit-Release
mingw32-make.exe -j4

# 4. Развертывание
cd ..\..
.\deploy_app.ps1
```

#### Вариант 2: Qt Creator (GUI)

1. Откройте `CorgiBox.pro` в Qt Creator
2. Выберите комплект **Desktop Qt 6.10.1 MinGW 64-bit**
3. Сборка → Собрать проект
4. Запустите `.\deploy_app.ps1` для создания пакета развертывания

### Подробные инструкции по сборке

#### Шаг 1: Сборка Go компонента ядра

Компонент Go (`corgibox_core.exe`) должен быть собран первым:

```bash
# Windows (Git Bash или WSL)
cd libs
export GOOS=windows
export GOARCH=amd64
source env_deploy.sh
bash build_go.sh
```

**Результат:** `deployment/windows64/corgibox_core.exe`

#### Шаг 2: Конфигурация CMake

```powershell
cmake -S . -B build\Desktop_Qt_6_10_1_MinGW_64_bit-Release `
  -G "MinGW Makefiles" `
  -DCMAKE_BUILD_TYPE=Release `
  -DCMAKE_PREFIX_PATH="libs/deps/built;C:/Qt/6.10.1/mingw_64"
```

**Примечание:** Измените `CMAKE_PREFIX_PATH` в соответствии с путем установки Qt.

#### Шаг 3: Сборка Qt приложения

```powershell
cd build\Desktop_Qt_6_10_1_MinGW_64_bit-Release
mingw32-make.exe -j4
```

#### Шаг 4: Развертывание приложения

```powershell
cd ..\..
.\deploy_app.ps1
```

Скрипт `deploy_app.ps1` выполнит:
- Копирование `corgibox.exe` в директорию `deploy/`
- Копирование `corgibox_core.exe` из `deployment/windows64/`
- Копирование всех зависимостей Qt с помощью `windeployqt`
- Копирование дополнительных файлов конфигурации

**Результат:** Полное приложение в директории `deploy/`

### Запуск приложения

```powershell
cd deploy
.\corgibox.exe
```

### Структура проекта

```
CorgiBox/
├── build/              # Артефакты сборки (временные, не в релизе)
├── deploy/             # Финальный пакет для распространения (создается после сборки)
├── deployment/         # Предсобранные бинарники (corgibox_core.exe)
├── go/                 # Исходный код Go (nekobox_core)
│   ├── cmd/
│   │   └── nekobox_core/   # Основное приложение ядра
│   └── ...
├── libs/               # Скрипты сборки и зависимости
│   ├── build_go.sh     # Скрипт сборки Go ядра
│   └── deps/           # Зависимости (если собраны локально)
├── main/               # Основной код приложения
├── res/                # Ресурсы Qt (иконки, стили и т.д.)
├── sing-box/           # Исходный код библиотеки sing-box
├── ui/                 # Исходный код Qt UI
└── CMakeLists.txt      # Конфигурация сборки CMake
```

### Отличия от оригинального проекта

Этот проект включает множество модификаций по сравнению с оригинальным `nekoray`:

- **Удалено:** Статистика и отображение трафика
- **Удалено:** Функциональность тестирования скорости
- **Удалено:** Архивация групп
- **Удалено:** Клик по "Mixed" для открытия настроек
- **Изменено:** Позиции элементов UI (лейбл Mixed перенесен в верхнюю панель)
- **Изменено:** Пресет маршрутизации "Bypass LAN and China" → "Bypass LAN" (удалены китайские geoip)
- **Изменено:** Управление шириной колонок (всегда включено)
- **Изменено:** Логика иконки в трее (зеленый=работает, желтый=подключается, красный=не работает)
- **Исправлено:** Процесс выхода приложения (улучшенная очистка)
- **Исправлено:** Применение темы при запуске

### Благодарности

**Ядро:**
- [SagerNet/sing-box](https://github.com/SagerNet/sing-box)

**GUI (Оригинал):**
- [nekoray](https://github.com/MatsuriDayo/nekoray)

**Библиотеки:**
- [Qt](https://www.qt.io/)
- [protobuf](https://github.com/protocolbuffers/protobuf)
- [yaml-cpp](https://github.com/jbeder/yaml-cpp)
