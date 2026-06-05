@echo off
echo ====================================
echo  ATSCheck - 部署到 GitHub
echo ====================================
echo.

cd /d "%~dp0"

echo [1/4] 初始化 Git 仓库...
if not exist .git (
    git init
    git add .
    git commit -m "init"
    git branch -m main
) else (
    echo Git 仓库已存在
)

echo [2/4] 设置远程仓库...
git remote add origin https://github.com/aigc1031142027-lab/ats-optimizer.git 2>nul

echo [3/4] 推送到 GitHub...
echo 注意：如果弹出登录窗口，请输入你的 GitHub 账号密码或 Token
echo.
git push -u origin main

echo.
echo [4/4] 完成！
echo.
echo 接下来请访问 https://railway.app 并登录 GitHub
echo 点击 New Project -^> Deploy from GitHub repo
echo 选择 ats-optimizer 仓库即可自动部署
echo.
pause
