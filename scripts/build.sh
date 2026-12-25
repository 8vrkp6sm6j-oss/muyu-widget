#!/bin/bash
# 云端 Mac 上用 swiftc 命令行编出含 Widget 扩展的最小 IPA（无 Xcode 工程）。
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

SDK=$(xcrun --sdk iphoneos --show-sdk-path)
echo "SDK: $SDK"
echo "Xcode: $(xcodebuild -version | head -1)"

APP=Payload/MuyuWidget.app
EX="$APP/PlugIns/MuyuWidgetExtension.appex"
rm -rf Payload build MuyuWidget.ipa
mkdir -p "$EX"

# 主 App
xcrun swiftc \
  -target arm64-apple-ios17.0 \
  -sdk "$SDK" \
  -framework SwiftUI -framework Combine -framework Foundation -framework UIKit \
  -o "$APP/MuyuWidget" \
  app/Sources/App.swift

# 挂件扩展
xcrun swiftc \
  -target arm64-apple-ios17.0 \
  -sdk "$SDK" \
  -application-extension \
  -framework WidgetKit -framework SwiftUI -framework Combine -framework Foundation \
  -o "$EX/MuyuWidgetExtension" \
  widget/Sources/MuyuWidget.swift

cp app/Info.plist "$APP/Info.plist"
cp widget/Info.plist "$EX/Info.plist"

# Ad-hoc 签名（侧载时由全能签重签）
codesign --sign - --force "$EX" || true
codesign --sign - --force "$APP" || true

zip -qr MuyuWidget.ipa Payload
echo "=== Built ==="
ls -la MuyuWidget.ipa
unzip -l MuyuWidget.ipa
