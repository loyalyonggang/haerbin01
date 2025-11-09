#!/bin/bash

# 东北冰雪之旅 - GitHub 推送脚本
# 使用方法：./push.sh

echo "=========================================="
echo "  东北冰雪之旅 - GitHub 推送工具"
echo "=========================================="
echo ""

# 检查是否在正确的目录
if [ ! -f "index.html" ]; then
    echo "❌ 错误：请在项目根目录运行此脚本"
    exit 1
fi

echo "📂 当前目录：$(pwd)"
echo ""

# 显示当前状态
echo "📊 检查 Git 状态..."
git status
echo ""

# 显示待推送的提交
echo "📝 待推送的提交："
git log origin/main..HEAD --oneline 2>/dev/null || git log --oneline -3
echo ""

# 询问是否继续
read -p "🚀 是否推送到 GitHub？(y/n) " -n 1 -r
echo ""

if [[ ! $REPLY =~ ^[Yy]$ ]]; then
    echo "❌ 已取消推送"
    exit 0
fi

echo ""
echo "📤 正在推送到 GitHub..."
echo ""
echo "⚠️  提示："
echo "   - 用户名：您的 GitHub 用户名"
echo "   - 密码：请使用 Personal Access Token（不是密码）"
echo ""
echo "🔑 如何获取 Token："
echo "   1. 访问：https://github.com/settings/tokens"
echo "   2. 点击 'Generate new token (classic)'"
echo "   3. 勾选 'repo' 权限"
echo "   4. 生成并复制 Token"
echo ""
echo "开始推送..."
echo ""

# 执行推送
git push -u origin main

# 检查推送结果
if [ $? -eq 0 ]; then
    echo ""
    echo "=========================================="
    echo "  ✅ 推送成功！"
    echo "=========================================="
    echo ""
    echo "🌐 接下来请开启 GitHub Pages："
    echo ""
    echo "步骤 1：访问仓库设置页面"
    echo "   👉 https://github.com/loyalyonggang/haerbin/settings/pages"
    echo ""
    echo "步骤 2：配置 Pages"
    echo "   - Source: Deploy from a branch"
    echo "   - Branch: main"
    echo "   - Folder: / (root)"
    echo "   - 点击 Save"
    echo ""
    echo "步骤 3：等待 1-2 分钟后访问"
    echo "   🎉 https://loyalyonggang.github.io/haerbin/"
    echo ""
    echo "=========================================="
    echo ""
    echo "📱 建议用手机浏览器打开以获得最佳体验！"
    echo ""
else
    echo ""
    echo "=========================================="
    echo "  ❌ 推送失败"
    echo "=========================================="
    echo ""
    echo "💡 常见问题："
    echo ""
    echo "1. 如果提示认证失败："
    echo "   - 确保使用 Personal Access Token（不是密码）"
    echo "   - Token 需要有 'repo' 权限"
    echo ""
    echo "2. 如果提示没有权限："
    echo "   - 确认您是仓库的所有者"
    echo "   - 或者 fork 仓库后修改远程地址"
    echo ""
    echo "3. 如果想使用 SSH："
    echo "   git remote set-url origin git@github.com:loyalyonggang/haerbin.git"
    echo "   git push -u origin main"
    echo ""
    echo "📖 详细帮助请查看：部署指南.md"
    echo ""
    exit 1
fi

