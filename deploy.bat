@echo off
chcp 65001 >nul
cls
echo ==================================================
echo   ATSCheck - 一键部署到 GitHub + Railway
echo ==================================================
echo.

cd /d "%~dp0"

:: 如果存在 ZIP 包则自动解压
if exist ats-optimizer.zip (
    echo [检测到代码包，正在解压...]
    powershell -Command "Expand-Archive -Path 'ats-optimizer.zip' -DestinationPath '.' -Force" 2>nul
    echo [解压完成]
)

:: 检查项目目录
if not exist backend\main.py (
    echo [错误] 未找到项目文件，请确保 deploy.bat 和 ats-optimizer.zip 在同一个文件夹
    pause
    exit /b
)

:: 检查 Git
where git >nul 2>nul
if %errorlevel% neq 0 (
    echo [错误] 未检测到 Git，请先安装 https://git-scm.com
    pause
    exit /b
)

echo [1/4] 初始化 Git 仓库...
if not exist .git (
    git init
    echo Git 仓库已创建
) else (
    echo Git 仓库已存在
)

echo [2/4] 添加文件...
git add --all
echo 已添加 %cd% 下的所有文件

echo.
echo [3/4] 提交代码...
git commit -m "init: ATS resume optimizer" --allow-empty
git branch -m main 2>nul

echo.
echo [4/4] 推送到 GitHub...
echo.
echo 步骤说明：
echo   - 首次推送会弹出浏览器/Git 登录窗口
echo   - 用你的 GitHub 账号登录即可
echo   - 如果弹出命令行提示输入账号密码，输入你的 GitHub 用户名和 Token
echo.
ping 127.0.0.1 -n 2 >nul
git remote remove origin 2>nul
git remote add origin https://github.com/aigc1031142027-lab/ats-optimizer.git
git push -u origin main --force 2>&1

if %errorlevel% equ 0 (
    echo.
    echo ====== 推送成功！=======
    echo.
    echo 打开 https://railway.app 登录 GitHub
    echo 点击 New Project -^> Deploy from GitHub repo
    echo 选择 ats-optimizer 仓库
    echo Railway 会自动构建并部署，约 2 分钟后可用
    echo.
) else (
    echo.
    echo 推送遇到问题，请检查：
    echo 1. 网络是否正常
    echo 2. GitHub 账号密码是否正确
    echo 3. 仓库地址是否正确: https://github.com/aigc1031142027-lab/ats-optimizer
)
echo.
pause
