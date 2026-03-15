# Khoj Pro - 基于官方 Khoj 构建的中文增强版
# 支持 Zhipu GLM-4 / DeepSeek 等中文模型

FROM python:3.11-slim

LABEL maintainer="Khoj Pro <khoj-pro@openclaw.ai>"
LABEL version="1.0.0"

# 设置环境变量
ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1
ENV KHOJ_PRO_VERSION=1.0.0

# 安装系统依赖
RUN apt-get update && apt-get install -y --no-install-recommends \
    curl \
    git \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

# 创建工作目录
WORKDIR /app

# 复制源码
COPY khoj-src/ /app/khoj-src/

# 安装 Python 依赖
RUN cd /app/khoj-src && \
    pip install --no-cache-dir -e .

# 创建数据目录
RUN mkdir -p /root/.khoj /root/.config

# 暴露端口
EXPOSE 42110

# 健康检查
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD curl -f http://localhost:42110/health || exit 1

# 启动命令
CMD ["python", "-m", "khoj.main", "--host", "0.0.0.0", "--port", "42110"]
