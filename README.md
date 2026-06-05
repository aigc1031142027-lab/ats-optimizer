# ATSCheck - 简历ATS优化器

让你的简历通过ATS筛选，获得更多面试机会。

## 快速本地启动

```bash
cd backend
pip install -r requirements.txt
uvicorn main:app --host 0.0.0.0 --port 8000 --reload
```

打开浏览器访问 http://localhost:8000

## 部署到 Railway (免费)

1. 推送代码到 GitHub
2. 打开 https://railway.app 用 GitHub 登录
3. New Project → Deploy from GitHub repo → 选择仓库
4. Railway 自动检测 Dockerfile 并部署
5. 获取公网地址

## 技术栈

- 后端：Python FastAPI
- 前端：原生 HTML/CSS/JS
