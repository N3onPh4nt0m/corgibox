# CorgiBox Qt Project File
# For building and deploying with Qt Creator

QT += core gui network widgets svg

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

TARGET = corgibox
TEMPLATE = app

# Version
VERSION = 1.0.0

# Compiler flags
CONFIG += c++17
CONFIG += release
CONFIG += warn_on
CONFIG -= debug

# Automatically find source files
SOURCES += $$files(*.cpp, true)
HEADERS += $$files(*.hpp, true)
HEADERS += $$files(*.h, true)
FORMS += $$files(*.ui, true)

# Exclude 3rdparty protobuf generated files
SOURCES -= $$files(*/pb.cc, true)
SOURCES -= $$files(*/pb.h, true)

RESOURCES += res/corgi.qrc
TRANSLATIONS += translations/ru_RU.ts

# Include and library paths
INCLUDEPATH += $$PWD $$PWD/main $$PWD/ui $$PWD/db $$PWD/fmt $$PWD/sub $$PWD/sys $$PWD/rpc $$PWD/3rdparty $$PWD/libs/deps/built/include
LIBS += -L$$PWD/libs/deps/built/lib -lyaml-cpp -lprotobuf -lgrpc++ -lgrpc -lgpr -lssl -lcrypto -lz -lws2_32 -luser32 -lrasapi32 -liphlpapi

# Note: Use deploy_app.ps1 script for deployment after building
# QMAKE_POST_LINK += $$quote(cmd /c "$$PWD/deploy_app.ps1")

# Windows specific
win32 {
    RC_ICONS = res/corgibox.ico
    QMAKE_TARGET_COMPANY = "CorgiBox"
    QMAKE_TARGET_PRODUCT = "CorgiBox"
    QMAKE_TARGET_DESCRIPTION = "CorgiBox VPN Client"
}

# Build output directory
DESTDIR = $$BUILD_DIR
OBJECTS_DIR = $$BUILD_DIR/obj
MOC_DIR = $$BUILD_DIR/moc
RCC_DIR = $$BUILD_DIR/rcc
UI_DIR = $$BUILD_DIR/ui
