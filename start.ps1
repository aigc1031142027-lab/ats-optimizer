# ATSCheck - Resume ATS Optimizer Startup Script

Write-Host "`n=== ATSCheck - 简历ATS优化器 ===" -ForegroundColor Cyan
Write-Host "正在启动服务..." -ForegroundColor Yellow

# Change to project root
Set-Location (Split-Path $MyInvocation.MyCommand.Path -Parent)

# Install dependencies
Write-Host "`n[1/3] 检查Python依赖..." -ForegroundColor Green
pip install -r backend/requirements.txt -q

# Check if dependencies installed successfully
if ($LASTEXITCODE -ne 0) {
    Write-Host "依赖安装失败，尝试逐个安装..." -ForegroundColor Yellow
    pip install fastapi uvicorn python-multipart pymupdf python-docx pydantic
}

# Start server
Write-Host "`n[2/3] 启动后端服务..." -ForegroundColor Green
Write-Host "`n访问地址: http://localhost:8000" -ForegroundColor Cyan
Write-Host "按 Ctrl+C 停止服务`n" -ForegroundColor Yellow

# Set environment variables (configure your API key here if using AI features)
# $env:ATS_AI_API_KEY = "your-api-key-here"
# $env:ATS_AI_API_BASE = "https://api.openai.com/v1"

Set-Location backend
python -m uvicorn main:app --host 0.0.0.0 --port 8000 --reload
