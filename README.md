# Open Code Now

一个简洁的 macOS 应用，点击即可在当前 Finder 目录启动 OpenCode。

![Open Code Now](docs/screenshot.png)

## ✨ 功能特点

- 🚀 **一键启动** - 点击图标自动进入 OpenCode
- 📁 **智能路径** - 自动获取当前 Finder 目录
- 🔧 **工具栏集成** - 支持添加到 Finder 工具栏
- 🎨 **自定义图标** - 使用你喜欢的图标

## 📦 下载安装

### 方法一：DMG 安装包（推荐）

1. 下载 [OpenCodeNow-Installer.dmg](https://github.com/qingtengCHINA/OpenCodeNow/releases)
2. 双击打开 DMG
3. 将 `Open Code Now.app` 拖到 `Applications` 文件夹
4. 完成！

### 方法二：从源码编译

```bash
git clone https://github.com/qingtengCHINA/OpenCodeNow.git
cd OpenCodeNow
./scripts/create-dmg.sh
```

## 🧭 使用方法

### 添加到 Finder 工具栏

1. 打开 Finder
2. 按住 `⌘⌥` (Command+Option)
3. 将应用拖到工具栏
4. 在任意文件夹窗口中点击图标即可启动

### 行为说明

- **有选中文件/文件夹** → 进入该目录
- **无选中但有打开窗口** → 进入当前窗口目录
- **无选中无窗口** → 进入桌面

## 📁 项目结构

```
OpenCodeNow/
├── Open Code Now.app/        # macOS 应用
├── installer/                # 安装相关
│   └── background.png        # DMG 背景图
├── scripts/                  # 构建脚本
│   └── create-dmg.sh         # DMG 创建脚本
├── docs/                     # 文档
└── README.md
```

## 🔧 自定义

### 更换图标

1. 在 Finder 中右键点击应用
2. 选择「显示简介」
3. 将新图标拖到左上角覆盖

### 修改默认行为

编辑 `Open Code Now.app/Contents/MacOS/Open Code Now` 脚本：

```bash
# 修改 TARGET_PATH 获取逻辑
# 默认使用 AppleScript 获取 Finder 路径
```

## 🤝 贡献

欢迎提交 Issue 和 Pull Request！

## 📄 许可证

MIT License - 自由使用和分发。

## 🙏 致谢

- [OpenCode](https://opencode.ai) - 优秀的 AI 编程助手
- [create-dmg](https://github.com/create-dmg/create-dmg) - DMG 创建工具
