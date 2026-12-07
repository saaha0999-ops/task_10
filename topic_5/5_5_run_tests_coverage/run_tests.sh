#!/usr/bin/env bash
set -e
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
echo "Отчёт: coverage/html/index.html"
