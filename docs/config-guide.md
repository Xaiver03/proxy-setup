# 配置文件说明

## 为什么配置文件不在仓库中？

Mihomo 的配置文件包含敏感信息：
- 订阅链接（包含你的账号信息）
- 代理服务器地址和密码
- 个人节点配置

为了安全，这些文件不应该提交到公开仓库。

## 如何获取配置？

### 方法 1：使用订阅链接（推荐）

这是最简单的方式，安装时直接使用订阅链接：

```bash
./install.sh --subscription "你的订阅链接"
```

脚本会自动：
1. 下载订阅配置
2. 优化节点优先级（按照 Best Practice）
3. 配置端口为 7890
4. 启动服务

### 方法 2：使用现有配置文件

如果你已经有配置文件：

```bash
./install.sh --config /path/to/your/config.yaml
```

### 方法 3：使用模板配置

如果你想手动配置节点：

```bash
./install.sh
```

这会使用 `config/mihomo-template.yaml` 模板，然后你需要：
1. 编辑 `/etc/mihomo/config.yaml`
2. 在 `proxies:` 部分添加你的节点
3. 重启服务：`clash restart`

## 配置文件位置

安装后，配置文件在：
- **主配置**: `/etc/mihomo/config.yaml`
- **备份**: `/etc/mihomo/config.yaml.backup`（如果使用订阅）

## 更新订阅配置

如果你的订阅更新了（新增节点、修改密码等）：

```bash
# 方法 1：使用安装脚本更新
./install.sh --update --subscription "你的订阅链接"

# 方法 2：手动下载
curl -o /etc/mihomo/config.yaml "你的订阅链接"
clash restart

# 方法 3：使用 clash 命令（如果配置了订阅链接）
clash update  # 需要先配置订阅链接
```

## 配置文件结构

```yaml
# 基础配置
port: 7890                    # HTTP/HTTPS 代理端口
socks-port: 7891             # SOCKS5 代理端口
allow-lan: false             # 是否允许局域网连接
mode: Rule                   # 模式：Rule/Global/Direct
log-level: info              # 日志级别
external-controller: 127.0.0.1:9090  # 控制端口

# DNS 配置
dns:
  enable: true
  nameserver:
    - 223.5.5.5
    - 119.29.29.29

# 代理节点（从订阅获取或手动添加）
proxies:
  - name: 节点名称
    type: ss/vmess/trojan
    server: 服务器地址
    port: 端口
    # ... 其他配置

# 代理组（Best Practice 优化）
proxy-groups:
  - name: 🔰 选择节点
    type: select
    proxies:
      - 🇬🇧 英国节点  # GitHub/Anthropic 最优
      - 🇺🇲 美国节点  # 美国服务最优
      # ...

# 分流规则
rules:
  - DOMAIN-SUFFIX,anthropic.com,🤖 AI服务
  - DOMAIN-SUFFIX,github.com,🐙 GitHub
  # ...
```

## 保护你的配置

### 1. 本地备份

```bash
# 备份配置
cp /etc/mihomo/config.yaml ~/mihomo-config-backup.yaml

# 加密备份（推荐）
tar czf - /etc/mihomo/config.yaml | openssl enc -aes-256-cbc -e > ~/mihomo-config.tar.gz.enc
```

### 2. 私有仓库

如果你想用 Git 管理配置，创建一个**私有仓库**：

```bash
# 创建私有配置仓库
mkdir ~/mihomo-private-config
cd ~/mihomo-private-config
git init

# 复制配置
cp /etc/mihomo/config.yaml .

# 提交到私有仓库
git add config.yaml
git commit -m "My mihomo config"
git remote add origin git@github.com:YOUR_USERNAME/mihomo-private-config.git
git push -u origin main
```

### 3. 环境变量

对于订阅链接，可以使用环境变量：

```bash
# 在 ~/.bashrc 中添加
export MIHOMO_SUBSCRIPTION="你的订阅链接"

# 使用时
./install.sh --subscription "$MIHOMO_SUBSCRIPTION"
```

## 常见问题

### Q: 我的订阅链接在哪里？
A: 通常在你的代理服务商的用户中心，找到"订阅链接"或"Clash 订阅"。

### Q: 订阅配置会覆盖我的自定义规则吗？
A: 是的。如果你有自定义规则，建议：
1. 先下载订阅配置
2. 手动合并你的自定义规则
3. 使用 `--config` 参数安装

### Q: 如何在多台机器上使用相同配置？
A:
1. 使用订阅链接（推荐）
2. 或者创建私有 Git 仓库
3. 或者使用加密的云存储

### Q: 配置文件丢失了怎么办？
A:
1. 如果有订阅链接，重新下载即可
2. 如果有备份，恢复备份
3. 联系你的代理服务商重新获取

## 安全建议

1. ⚠️ **永远不要**将包含订阅链接或密码的配置文件提交到公开仓库
2. ✅ 定期备份配置文件
3. ✅ 使用强密码保护你的代理账号
4. ✅ 定期更新订阅配置
5. ✅ 不要分享你的订阅链接给他人

## 示例工作流

### 新机器安装

```bash
# 1. 克隆安装脚本仓库
git clone https://github.com/YOUR_USERNAME/proxy-setup.git
cd proxy-setup

# 2. 使用订阅链接安装
./install.sh --subscription "你的订阅链接"

# 3. 验证安装
clash status
clash test

# 4. 配置 Claude Code
source ~/.bashrc
```

### 更新配置

```bash
# 1. 进入安装目录
cd proxy-setup

# 2. 更新订阅
./install.sh --update --subscription "你的订阅链接"

# 3. 验证更新
clash restart
clash status
```

### 迁移到新机器

```bash
# 在旧机器上
scp /etc/mihomo/config.yaml user@new-machine:/tmp/

# 在新机器上
cd proxy-setup
./install.sh --config /tmp/config.yaml
```
