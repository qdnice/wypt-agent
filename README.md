# 网英Linux平台（wypt）

> 会自动防御攻击的 Linux 服务器运维面板 · 一行命令安装 · 让运维安全高效

[![官网](https://img.shields.io/badge/官网-www.wypt.net-22c55e)](https://www.wypt.net)
[![系统](https://img.shields.io/badge/支持-Ubuntu%20%7C%20Debian%20%7C%20Rocky%20%7C%20Alma-blue)](#安装)
[![版本](https://img.shields.io/badge/版本-2.4.x-22c55e)](#)

## 它是什么

网英Linux平台是一个用 Go 编写的 Linux 服务器运维面板，把**网站、数据库、SSL、Docker 应用、监控与自动防御**放在一个面板里。它不只是"装完建站"，而是会在攻击发生的那一刻自动处理：

- **CC / 恶意采集 / 目录扫描**：实时解析访问日志，按频率、路径、UA、来源网段识别并自动封禁；
- **Cloudflare 自动联动**：检测到攻击自动切换 Under Attack，攻击停止后自动恢复原级别；
- **SSH / 面板防爆破**：登录失败锁定、Fail2ban、IP/地区/UA 限制、动态口令；
- **自动恢复**：处置有记录，封禁与防护级别到时间自动解除；
- **不依赖 Cloudflare**：不在 CF 的站点由本机防火墙自动封禁，两种方式可同时生效。

## 我能干什么

本仓库提供单文件宣传页 **[index.html](index.html)**（无外部依赖，直接打开或部署到 GitHub Pages 即可）：

- 自动防御流程与实时防御状态示意
- 核心功能（建站 / SSL / 数据库 / Docker / 监控 / API）
- 适合人群：个人站长、中小企业运维、电商内容站、建站服务商、私有部署、开发者与 AI 应用
- 与传统运维的对比
- 安装命令与常见问题

> 如果仓库开启了 GitHub Pages（Settings → Pages → 分支选 `main`、目录 `/`），页面地址为：
> `https://qdnice.github.io/wypt-agent/`

## 安装

在干净的 Linux 服务器上以 root 执行：

```bash
wget -O install.sh https://agent.wypt.net/install.sh && sudo bash install.sh
```

安装脚本会自动完成依赖安装、面板部署、systemd 服务、随机安全入口、随机端口与防火墙放行。安装完成后打开终端输出的地址即可使用。

支持系统：Ubuntu 20.04+ / Debian 11+ / Rocky 8+ / Alma 8+ / CentOS Stream 8+。

## 下载

当前提供 **Linux x86_64** 主程序与通用安装脚本（暂无 Windows / macOS 服务端版本，arm64 暂无官方下载）：

| 文件 | 说明 | 链接 |
|---|---|---|
| `install.sh` | 一键安装脚本，自动识别 Ubuntu / Debian / Rocky / Alma / CentOS Stream | <https://agent.wypt.net/install.sh> |
| `agent_bin.gz` | 主程序压缩版（约 5.7 MB，Linux x86_64） | <https://agent.wypt.net/agent_bin.gz> |
| `agent_bin` | 主程序未压缩版（约 14.7 MB，Linux x86_64） | <https://agent.wypt.net/agent_bin> |
| `version.json` | 当前版本信息 | <https://agent.wypt.net/version.json> |

离线安装示例：

```bash
wget -O /tmp/wa_new.gz https://agent.wypt.net/agent_bin.gz
gunzip -c /tmp/wa_new.gz > /usr/local/bin/wa && chmod +x /usr/local/bin/wa
/usr/local/bin/wa --install
```

## 核心功能

| 模块 | 能力 |
|---|---|
| 网站 | PHP / 静态 / 反向代理站点，伪静态、防盗链、密码访问、重定向 |
| 数据库 | MySQL / MariaDB / PostgreSQL / Redis（RHEL 10 为 Valkey），建库、授权、远程、备份 |
| SSL | Let's Encrypt / ZeroSSL 自动申请与续期，失败回滚，强制 HTTPS |
| Docker | 220+ 应用一键安装，自动建库与注入连接信息，实例独立启停/卸载/改端口 |
| 安全 | 自动防 CC/采集、WAF、防火墙、Fail2ban、登录限制、OTP/Passkey |
| 监控 | CPU/内存/磁盘/网络/负载，告警支持微信、钉钉、飞书、企业微信、邮件、短信、Webhook |
| 其他 | 文件管理、计划任务、备份还原、Web 终端、API、多节点控制端 |

## 相关链接

- 官网：<https://www.wypt.net>
- 使用手册：<https://www.wypt.net/manual.html>
- Linux 基础命令：<https://www.wypt.net/linux-commands.html>
- API 接口文档：<https://www.wypt.net/api.html> / [PDF](https://www.wypt.net/api-doc.pdf)
- 开源协议：<https://www.wypt.net/open-source.html>
- 用户协议：<https://www.wypt.net/agreement-user.html>
- 隐私声明：<https://www.wypt.net/agreement-privacy.html>

## 说明

- 本仓库目前包含安装脚本与宣传页；面板主程序为闭源分发。
- 宣传页中的防御状态为展示用示例数据，实际数据以面板内「司令部 / 防火墙 / WAF」页面为准。
