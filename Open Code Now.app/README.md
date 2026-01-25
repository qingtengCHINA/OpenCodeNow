# Open Code Now - Finder Toolbar 图标设置

## 使用方法

### 1. 添加到 Finder 工具栏

1. 打开 Finder
2. 按住 **Command + Option** 键
3. 将 `/Applications/Open Code Now.app` 拖拽到 Finder 工具栏
4. 松开按键，图标的「+」号会变成「✓」
5. 在任意文件夹窗口中点击该图标即可启动 OpenCode

### 2. 使用自定义图标

如果你的图标 (`opennow icon.jpg`) 显示不正确，可以：

**方法 A：使用预览转换**
```bash
# 转换图标为.icns格式
sips -z 1024 1024 "$HOME/Downloads/logo文件/opennow icon.jpg" --out /tmp/icon_1024.png
cp /tmp/icon_1024.png /Applications/Open\ Code\ Now.app/Contents/Resources/icon_1024x1024.png
cp /tmp/icon_1024.png /Applications/Open\ Code\ Now.app/Contents/Resources/icon_512x512.png
cp /tmp/icon_1024.png /Applications/Open\ Code\ Now.app/Contents/Resources/icon_256x256.png
```

**方法 B：手动设置图标**
1. 在 Finder 中右键点击 `Open Code Now.app`
2. 选择「显示简介」(Get Info)
3. 将你的图标图片拖到应用图标上覆盖

### 3. 功能说明

- **当前文件夹**：自动获取 Finder 中当前选中的文件夹
- **无选中**：获取当前打开的 Finder 窗口路径
- **无窗口**：使用桌面路径
- **自动启动**：打开终端并在该目录下执行 `opencode`

### 4. 故障排除

如果图标不显示：
```bash
# 重启 Finder
killall Finder

# 或者清除图标缓存
sudo rm -rf /Library/Caches/com.apple.iconservices.store
```

## 图标文件位置

- Finder 工具栏图标: `Resources/ToolbarItemIcon.png` (22x22)
- Dock/App 图标: `Resources/icon_*.png` (多尺寸)
