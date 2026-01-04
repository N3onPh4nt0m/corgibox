#!/bin/bash
# Версия скрипта сборки зависимостей для MinGW (без Ninja)

set -e

cd libs

# 参数
if [ -z $cmake ]; then
  cmake="cmake"
fi
if [ -z $deps ]; then
  deps="deps"
fi

# Проверка компиляторов и make
if [ -z "$CC" ]; then
  # Пробуем найти gcc в стандартных местах Qt
  if [ -f "/c/Qt/Tools/mingw1310_64/bin/gcc.exe" ]; then
    export CC=/c/Qt/Tools/mingw1310_64/bin/gcc.exe
  else
    export CC=gcc
  fi
fi
if [ -z "$CXX" ]; then
  if [ -f "/c/Qt/Tools/mingw1310_64/bin/g++.exe" ]; then
    export CXX=/c/Qt/Tools/mingw1310_64/bin/g++.exe
  else
    export CXX=g++
  fi
fi

# Находим mingw32-make
if [ -f "/c/Qt/Tools/mingw1310_64/bin/mingw32-make.exe" ]; then
  MAKE_PROG="/c/Qt/Tools/mingw1310_64/bin/mingw32-make.exe"
elif [ -f "/c/Qt/Tools/mingw1310_64/bin/make.exe" ]; then
  MAKE_PROG="/c/Qt/Tools/mingw1310_64/bin/make.exe"
else
  MAKE_PROG="mingw32-make"
fi

echo "Используется компилятор C: $CC"
echo "Используется компилятор C++: $CXX"
echo "Используется make: $MAKE_PROG"

# libs/deps/...
mkdir -p $deps
cd $deps
if [ -z $NKR_PACKAGE ]; then
  INSTALL_PREFIX=$PWD/built
else
  INSTALL_PREFIX=$PWD/package
fi
rm -rf $INSTALL_PREFIX
mkdir -p $INSTALL_PREFIX

#### clean ####
clean() {
  rm -rf dl.zip yaml-* zxing-* protobuf
}

#### ZXing v2.0.0 ####
echo "Сборка ZXing..."
if [ -f dl.zip ]; then
  rm -f dl.zip
fi
curl -L -o dl.zip https://github.com/nu-book/zxing-cpp/archive/refs/tags/v2.0.0.zip
unzip -q -o dl.zip

cd zxing-*
mkdir -p build
cd build
rm -rf CMakeCache.txt CMakeFiles

$cmake .. -G "MinGW Makefiles" \
  -DCMAKE_C_COMPILER="$CC" \
  -DCMAKE_CXX_COMPILER="$CXX" \
  -DCMAKE_MAKE_PROGRAM="$MAKE_PROG" \
  -DBUILD_SHARED_LIBS=OFF \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_EXAMPLES=OFF \
  -DBUILD_BLACKBOX_TESTS=OFF \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX
$MAKE_PROG -j$(nproc 2>/dev/null || echo 4)
$MAKE_PROG install

cd ../..

#### yaml-cpp ####
echo "Сборка yaml-cpp..."
if [ -f dl.zip ]; then
  rm -f dl.zip
fi
curl -L -o dl.zip https://github.com/jbeder/yaml-cpp/archive/refs/tags/yaml-cpp-0.7.0.zip
unzip -q -o dl.zip

cd yaml-*
mkdir -p build
cd build
rm -rf CMakeCache.txt CMakeFiles

# Исправляем CMakeLists.txt для совместимости с новыми версиями CMake
if [ -f "../CMakeLists.txt" ]; then
  sed -i 's/cmake_minimum_required(VERSION 3.4)/cmake_minimum_required(VERSION 3.5)/g' ../CMakeLists.txt
fi

$cmake .. -G "MinGW Makefiles" \
  -DCMAKE_C_COMPILER="$CC" \
  -DCMAKE_CXX_COMPILER="$CXX" \
  -DCMAKE_MAKE_PROGRAM="$MAKE_PROG" \
  -DCMAKE_POLICY_DEFAULT_CMP0144=NEW \
  -DBUILD_SHARED_LIBS=OFF \
  -DBUILD_TESTING=OFF \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX
$MAKE_PROG -j$(nproc 2>/dev/null || echo 4)
$MAKE_PROG install

cd ../..

#### protobuf ####
echo "Сборка Protobuf (это может занять время)..."
git clone --recurse-submodules -b v21.4 --depth 1 --shallow-submodules https://github.com/protocolbuffers/protobuf

mkdir -p protobuf/build
cd protobuf/build
rm -rf CMakeCache.txt CMakeFiles

$cmake .. -G "MinGW Makefiles" \
  -DCMAKE_C_COMPILER="$CC" \
  -DCMAKE_CXX_COMPILER="$CXX" \
  -DCMAKE_MAKE_PROGRAM="$MAKE_PROG" \
  -DCMAKE_BUILD_TYPE=Release \
  -DBUILD_SHARED_LIBS=OFF \
  -Dprotobuf_MSVC_STATIC_RUNTIME=OFF \
  -Dprotobuf_BUILD_TESTS=OFF \
  -DCMAKE_INSTALL_PREFIX=$INSTALL_PREFIX
$MAKE_PROG -j$(nproc 2>/dev/null || echo 4)
$MAKE_PROG install

cd ../..

####
clean

echo "Зависимости собраны в: $INSTALL_PREFIX"

