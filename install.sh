#!/bin/bash

if [ "$EUID" -ne 0 ]; then
  echo "❌ 请使用 sudo 运行此脚本！"
  exit 1
fi

UUID=$1
if [ -z "$UUID" ]; then
    echo "❌ 错误: 请提供面板 UUID"
    exit 1
fi

echo "⏳ 正在准备安装目录..."
mkdir -p /usr/local/bin
systemctl stop wa 2>/dev/null
systemctl stop wypt-agent 2>/dev/null

echo "⏳ 正在下载网鹰反虫 Agent 核心程序..."
# 🌟 已更新为自定义域名下载地址
curl -sSL -o /tmp/wa_new https://agent.wypt.net/agent_bin
if [ $? -ne 0 ]; then
    echo "❌ 下载失败，请检查网络或源站是否正常！"
    exit 1
fi

mv -f /tmp/wa_new /usr/local/bin/wa
chmod +x /usr/local/bin/wa

# 获取公网 IP 传给程序作为环境变量
PUBLIC_IP=$(curl -s http://ip-api.com/line/?fields=query)
export WYPT_PUBLIC_IP=$PUBLIC_IP

echo "🚀 正在初始化配置并启动后台服务..."
/usr/local/bin/wa $UUID
