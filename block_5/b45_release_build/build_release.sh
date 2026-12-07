#!/usr/bin/env bash
set -e
flutter clean
flutter pub get
flutter build apk --split-per-abi
flutter build appbundle
ls -lh build/app/outputs/flutter-apk/*.apk
ls -lh build/app/outputs/bundle/release/*.aab
