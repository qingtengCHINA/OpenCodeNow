#!/bin/bash
# Open Code Now - DMG 创建脚本

set -e

APP_NAME="Open Code Now"
DMG_NAME="OpenCodeNow-Installer"

echo "🚀 开始创建 DMG 安装包..."

# 清理旧文件
rm -f "$DMG_NAME.dmg"

# 使用 create-dmg 创建专业 DMG
create-dmg \
  --volname "$APP_NAME" \
  --background "installer/background.png" \
  --window-pos 200 120 \
  --window-size 800 500 \
  --icon-size 120 \
  --icon "Open Code Now.app" 200 220 \
  --hide-extension "Open Code Now.app" \
  --app-drop-link 600 220 \
  --format UDZO \
  "$DMG_NAME.dmg" \
  "Open Code Now.app/"

if [ -f "$DMG_NAME.dmg" ]; then
  echo "✅ DMG 创建成功: $DMG_NAME.dmg"
  ls -lh "$DMG_NAME.dmg"
else
  echo "❌ DMG 创建失败，使用备用方法..."
  # 备用：使用 hdiutil
  hdiutil create -volname "$APP_NAME" -fs HFS+ \
    -srcfolder "Open Code Now.app" \
    -format UDZO -imagekey zlib-level=9 \
    "$DMG_NAME.dmg"
  ls -lh "$DMG_NAME.dmg"
fi

echo ""
echo "📋 安装说明:"
echo "1. 双击打开 DMG"
echo "2. 将图标拖到 Applications 文件夹"
echo "3. 在 Finder 中按 ⌘⌥ 拖动应用到工具栏"
