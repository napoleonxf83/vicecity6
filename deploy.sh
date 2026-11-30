#!/usr/bin/env bash
set -e
echo "=== NEON VICE 6 一键推送到 GitHub ==="
if [ ! -d ".git" ]; then
  git init
  git branch -M main
fi
if ! git remote get-url origin >/dev/null 2>&1; then
  read -p "请输入你的 GitHub 仓库地址 (例如 https://github.com/你的用户名/neon-vice-6.git): " REPO_URL
  git remote add origin "$REPO_URL"
fi
git add .
git commit -m "Deploy NEON VICE 6" || echo "没有新的改动需要提交"
git push -u origin main
echo "✅ 推送完成！请到 GitHub 仓库 Settings -> Pages 开启 GitHub Pages，即可在 iPad Safari 打开游玩！"
