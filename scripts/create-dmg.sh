#!/bin/bash
# Open Code Now - 简单 DMG 创建脚本

set -e

APP_NAME="Open Code Now"
DMG_NAME="OpenCodeNow-Installer"

echo "🚀 创建 DMG 安装包..."

# 清理旧文件
rm -f "$DMG_NAME.dmg"

# 创建临时目录
rm -rf "/tmp/$DMG_NAME"
mkdir -p "/tmp/$DMG_NAME"

# 复制应用
cp -R "Open Code Now.app" "/tmp/$DMG_NAME/"

# 复制 Buy Me a Coffee 图片
cp "installer/buymeacoffee.jpg" "/tmp/$DMG_NAME/"

# 创建 DMG（无背景）
create-dmg \
  --volname "$APP_NAME" \
  --window-pos 200 120 \
  --window-size 600 400 \
  --icon-size 100 \
  --icon "Open Code Now.app" 200 150 \
  --hide-extension "Open Code Now.app" \
  --app-drop-link 400 150 \
  "$DMG_NAME.dmg" \
  "/tmp/$DMG_NAME/"

if [ -f "$DMG_NAME.dmg" ]; then
    echo "✅ DMG 创建成功: $DMG_NAME.dmg"
    ls -lh "$DMG_NAME.dmg"
else
    echo "❌ DMG 创建失败"
    exit 1
fi
