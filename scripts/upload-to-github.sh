#!/bin/bash
# GitHub 上传脚本

set -e

echo "🚀 Open Code Now - GitHub 上传脚本"
echo ""

# 检查是否安装了 gh CLI
if ! command -v gh &> /dev/null; then
    echo "📦 安装 GitHub CLI..."
    brew install gh
fi

# 检查登录状态
echo "🔐 检查 GitHub 登录状态..."
if ! gh auth status &> /dev/null; then
    echo "请登录 GitHub:"
    gh auth login
fi

# 创建远程仓库（如果不存在）
REPO_NAME="OpenCodeNow"
ORG="qingtengCHINA"

echo "📋 创建远程仓库..."
gh repo create "$REPO_NAME" --public --description "一键启动 OpenCode 的 macOS 应用" || \
echo "仓库可能已存在，跳过创建"

# 添加远程仓库
echo "🔗 添加远程仓库..."
git remote add origin "git@github.com:$ORG/$REPO_NAME.git" 2>/dev/null || \
echo "远程仓库已配置"

# 推送到 GitHub
echo "📤 推送到 GitHub..."
git branch -M main
git push -u origin main

echo ""
echo "✅ 成功推送到: https://github.com/$ORG/$REPO_NAME"
echo ""
echo "📝 下一步:"
echo "1. 访问 https://github.com/$ORG/$REPO_NAME/releases"
echo "2. 点击 'Create a new release'"
echo "3. 上传 OpenCodeNow-Installer.dmg"
echo "4. 发布 Release"
