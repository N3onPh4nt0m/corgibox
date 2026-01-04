#!/bin/bash
# Скрипт для обновления зависимостей до последних версий на GitHub

set -e

source libs/env_deploy.sh
ENV_NEKORAY=1
source libs/get_source_env.sh

pushd ..

echo "Обновление зависимостей до последних версий..."

# Обновление sing-box
if [ ! -d "sing-box" ]; then
  git clone https://github.com/MatsuriDayo/sing-box.git
fi
pushd sing-box
git fetch origin
# Определяем ветку по умолчанию (проверяем main, затем master)
if git ls-remote --heads origin main | grep -q main; then
  DEFAULT_BRANCH="main"
elif git ls-remote --heads origin master | grep -q master; then
  DEFAULT_BRANCH="master"
else
  # Пробуем определить автоматически
  DEFAULT_BRANCH=$(git remote show origin 2>/dev/null | grep "HEAD branch" | sed 's/.*: //' || echo "main")
fi
git fetch origin "$DEFAULT_BRANCH"
LATEST_COMMIT=$(git rev-parse "origin/$DEFAULT_BRANCH")
echo "Последний коммит sing-box ($DEFAULT_BRANCH): $LATEST_COMMIT"
git checkout "$LATEST_COMMIT"
popd

# Обновление sing-quic
if [ ! -d "sing-quic" ]; then
  git clone https://github.com/MatsuriDayo/sing-quic.git
fi
pushd sing-quic
git fetch origin
# Определяем ветку по умолчанию (проверяем main, затем master)
if git ls-remote --heads origin main | grep -q main; then
  DEFAULT_BRANCH="main"
elif git ls-remote --heads origin master | grep -q master; then
  DEFAULT_BRANCH="master"
else
  # Пробуем определить автоматически
  DEFAULT_BRANCH=$(git remote show origin 2>/dev/null | grep "HEAD branch" | sed 's/.*: //' || echo "main")
fi
git fetch origin "$DEFAULT_BRANCH"
LATEST_COMMIT=$(git rev-parse "origin/$DEFAULT_BRANCH")
echo "Последний коммит sing-quic ($DEFAULT_BRANCH): $LATEST_COMMIT"
git checkout "$LATEST_COMMIT"
popd

# Обновление libneko
if [ ! -d "libneko" ]; then
  git clone https://github.com/MatsuriDayo/libneko.git
fi
pushd libneko
git fetch origin
# Определяем ветку по умолчанию (проверяем main, затем master)
if git ls-remote --heads origin main | grep -q main; then
  DEFAULT_BRANCH="main"
elif git ls-remote --heads origin master | grep -q master; then
  DEFAULT_BRANCH="master"
else
  # Пробуем определить автоматически
  DEFAULT_BRANCH=$(git remote show origin 2>/dev/null | grep "HEAD branch" | sed 's/.*: //' || echo "main")
fi
git fetch origin "$DEFAULT_BRANCH"
LATEST_COMMIT=$(git rev-parse "origin/$DEFAULT_BRANCH")
echo "Последний коммит libneko ($DEFAULT_BRANCH): $LATEST_COMMIT"
git checkout "$LATEST_COMMIT"
popd

popd

echo "Зависимости обновлены. Не забудьте обновить COMMIT_* в libs/get_source_env.sh с новыми хэшами!"

