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
# 🌟 已经改为下划线 agent_bin
curl -sSL -o /tmp/wa_new https://agent.wypt.net/agent_bin
if [ $? -ne 0 ]; then
    echo "❌ 下载失败，请检查网络或源站是否正常！"
    exit 1
fi

# 防呆校验：检查下载的文件是不是真正的 Linux 可执行程序
if ! file /tmp/wa_new | grep -q "ELF"; then
    echo "❌ 致命错误: 下载到的文件不是有效的可执行程序！"
    echo "💡 请检查 R2 中的文件是否拼写正确，或者是否开启了公共访问。"
    echo "以下是下载到的内容 (前 3 行)："
    echo "--------------------------------------------------"
    head -n 3 /tmp/wa_new
    echo "--------------------------------------------------"
    rm -f /tmp/wa_new
    exit 1
fi

mv -f /tmp/wa_new /usr/local/bin/wa
chmod +x /usr/local/bin/wa

# 获取公网 IP
PUBLIC_IP=$(curl -s http://ip-api.com/line/?fields=query)
export WYPT_PUBLIC_IP=$PUBLIC_IP

echo "🚀 正在初始化配置并启动后台服务..."
/usr/local/bin/wa $UUID
