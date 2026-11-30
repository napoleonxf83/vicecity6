@echo off
chcp 65001 >nul
echo === NEON VICE 6 一键推送到 GitHub ===
if not exist ".git" (
  git init
  git branch -M main
)
git remote get-url origin >nul 2>&1
if errorlevel 1 (
  set /p REPO_URL=请输入你的 GitHub 仓库地址 (如 https://github.com/你的用户名/neon-vice-6.git): 
  git remote add origin %REPO_URL%
)
git add .
git commit -m "Deploy NEON VICE 6"
git push -u origin main
echo.
echo 推送完成！请到 GitHub 仓库 Settings -^> Pages 开启 GitHub Pages，即可在 iPad 打开游玩！
pause
