#!/bin/bash

# 1. 检查 Root 权限
if [ "$EUID" -ne 0 ]; then
  echo "❌ 请使用 sudo 运行此脚本，否则无法使用封禁功能！"
  exit 1
fi

# 2. 接收 UUID
UUID=$1
if [ -z "$UUID" ]; then
    echo "❌ 错误: 请提供面板 UUID"
    exit 1
fi

# 3. 准备目录并停止旧服务
echo "⏳ 正在准备安装目录..."
mkdir -p /usr/local/bin
systemctl stop wa 2>/dev/null
systemctl stop wypt-agent 2>/dev/null

# 4. 安全下载
echo "⏳ 正在下载网鹰反虫 Agent 核心程序..."
curl -sSL -o /tmp/wa_new https://www.wypt.net/download/agent_bin
if [ $? -ne 0 ]; then
    echo "❌ 下载失败，请检查网络或源站是否正常！"
    exit 1
fi

mv -f /tmp/wa_new /usr/local/bin/wa
chmod +x /usr/local/bin/wa

# 5. 智能确认日志目录 (全自动，无需回车)
LOG_DIR="/www/wwwlogs"
if [ ! -d "$LOG_DIR" ]; then
    if [ -d "/var/log/nginx" ]; then
        LOG_DIR="/var/log/nginx"
    fi
fi
echo "📂 自动检测到的网站日志目录为: $LOG_DIR"

# 6. 获取公网 IP
echo "🔍 正在自动获取本机公网 IP..."
PUBLIC_IP=$(curl -s http://ip-api.com/line/?fields=query)
WHITELIST="\"127.0.0.1\""
if [ -n "$PUBLIC_IP" ]; then
    echo "   ✅ 获取成功: $PUBLIC_IP"
    WHITELIST="\"127.0.0.1\", \"$PUBLIC_IP\""
fi

# 7. 生成 config.json
echo "📝 正在生成配置文件 config.json..."
cat <<EOF > /usr/local/bin/config.json
{
    "control_plane_url": "https://www.wypt.net/api/report",
    "log_dir": "$LOG_DIR",
    "whitelist": [$WHITELIST],
    "panel_id": "$UUID",
    "cf_api_token": ""
}
EOF

# 8. 运行 Agent (自动安装服务并退出)
echo "🚀 正在启动 Wypt-Agent 并初始化系统服务..."
cd /usr/local/bin
./wa $UUID
