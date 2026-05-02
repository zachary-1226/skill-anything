# 使用官方 Python 3.11 镜像作为基础镜像
FROM python:3.11-slim

# 设置工作目录
WORKDIR /app

# 设置环境变量，防止 Python 生成 pyc 文件，并启用不缓冲的输出模式
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# 安装系统级依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 拷贝依赖配置文件
COPY requirements.txt /app/

# 安装 Python 依赖，并清理 pip 缓存
RUN pip install --no-cache-dir -r requirements.txt

# 拷贝项目的所有文件到容器的工作目录 /app 下（包含隐藏文件和 .git 文件夹）
COPY . /app/

# 暴露端口（如有 API 服务，默认 8000）
EXPOSE 8000

# 默认启动命令
CMD ["python", "main_app.py"]
