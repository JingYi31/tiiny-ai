@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo ==========================================
echo Tiiny Hero - GitHub Pages 一键部署脚本
echo ==========================================
echo.

REM 检查 gh CLI
gh auth status >nul 2>&1
if %errorlevel% neq 0 (
    echo [1/4] 请先登录 GitHub...
    gh auth login --web
    echo 登录完成后按任意键继续...
    pause >nul
)

echo [1/4] GitHub 已登录

echo [2/4] 初始化 Git 仓库...
git init
git add .
git commit -m "Initial commit: tiiny product page"

echo [3/4] 创建 GitHub 仓库并推送...
gh repo create tiiny-hero --public --source=. --push

echo [4/4] 开启 GitHub Pages...
gh api repos/JingYi31/tiiny-hero/pages --method POST -f source='{"branch":"main","path":"/"}' 2>nul || (
    echo.
    echo Pages 自动开启失败，请手动开启：
    echo 1. 访问 https://github.com/JingYi31/tiiny-hero/settings/pages
    echo 2. Source 选择 "Deploy from a branch"
    echo 3. Branch 选择 "main", folder 选择 "/ (root)"
    echo 4. 点击 Save
)

echo.
echo ==========================================
echo 部署完成！
echo 仓库地址: https://github.com/JingYi31/tiiny-hero
echo 访问地址: https://jingyi31.github.io/tiiny-hero/
echo ==========================================
pause
