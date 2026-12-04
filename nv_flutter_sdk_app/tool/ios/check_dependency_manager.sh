#!/bin/bash
set -euo pipefail

case "$1" in
  spm)
    grep -F 'package: "flutter_notifyvisitors"' \
      ios/Flutter/ephemeral/Packages/FlutterGeneratedPluginSwiftPackage/Package.swift
    if [[ -f ios/Podfile.lock ]]; then
      echo '::error::The SPM build fell back to CocoaPods.'
      exit 1
    fi
    ;;
  cocoapods)
    grep -F 'flutter_notifyvisitors (' ios/Podfile.lock
    grep -F 'notifyvisitorsNotificationService (2.0.0)' ios/Podfile.lock
    ;;
  *)
    echo '::error::Expected spm or cocoapods.'
    exit 1
    ;;
esac
