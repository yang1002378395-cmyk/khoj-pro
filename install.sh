#!/bin/bash
# Khoj Pro 一键安装脚本

set -e

echo "🚀 Khoj Pro 安装程序"
echo "===================="

# 检查 Docker
if ! command -v docker &> /dev/null; then
    echo "❌ Docker 未安装，请先安装 Docker"
    echo "   https://docs.docker.com/get-docker/"
    exit 1
fi

if ! command -v docker-compose &> /dev/null; then
    echo "❌ Docker Compose 未安装，请先安装"
    echo "   https://docs.docker.com/compose/install/"
    exit 1
fi

echo "✅ Docker 环境检查通过"

# 检查授权密钥
if [ -z "$KHOJ_PRO_LICENSE" ]; then
    echo "❌ 请设置 KHOJ_PRO_LICENSE 环境变量"
    echo "   export KHOJ_PRO_LICENSE=your-license-key"
    exit 1
fi

echo "✅ 授权密钥已设置"

# 创建配置文件
if [ ! -f ".env" ]; then
    echo "📝 创建配置文件..."
    cp .env.example .env
    # 更新授权密钥
    sed -i.bak "s/your-license-key/$KHOJ_PRO_LICENSE/" .env
    rm -f .env.bak
fi

# 构建镜像
echo "🔨 构建 Docker 镜像..."
docker-compose build

# 启动服务
echo "🚀 启动 Khoj Pro..."
docker-compose up -d

# 等待服务启动
echo "⏳ 等待服务启动..."
sleep 10

# 检查健康状态
if curl -sf http://localhost:42110/health > /dev/null; then
    echo ""
    echo "✅ Khoj Pro 启动成功！"
    echo ""
    echo "📍 访问地址: http://localhost:42110"
    echo "📧 管理员邮箱: $KHOJ_ADMIN_EMAIL"
    echo ""
    echo "🎉 开始使用你的 AI 第二大脑吧！"
else
    echo "⚠️  服务可能还在启动中，请稍后访问"
    echo "   查看日志: docker-compose logs -f"
fi
