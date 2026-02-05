# 配置示例

本文件展示了如何手动配置 Mihomo 代理节点。

## 完整配置示例

```yaml
# 基础配置
port: 7890
socks-port: 7891
allow-lan: false
mode: Rule
log-level: info
external-controller: 127.0.0.1:9090
unified-delay: true

# DNS 配置
dns:
  enable: true
  use-hosts: true
  nameserver:
    - 119.29.29.29
    - 223.5.5.5
    - tls://dns.google:853
    - https://dns.google/dns-query
  default-nameserver:
    - 119.29.29.29
    - 223.5.5.5

# 代理节点配置
proxies:
  # Shadowsocks 节点示例
  - name: 🇭🇰 香港节点01
    type: ss
    server: hk01.example.com
    port: 8388
    cipher: aes-256-gcm
    password: your-password
    udp: true

  # VMess 节点示例
  - name: 🇺🇲 美国节点01
    type: vmess
    server: us01.example.com
    port: 443
    uuid: your-uuid
    alterId: 0
    cipher: auto
    tls: true
    skip-cert-verify: false
    udp: true

  # Trojan 节点示例
  - name: 🇯🇵 日本节点01
    type: trojan
    server: jp01.example.com
    port: 443
    password: your-password
    sni: jp01.example.com
    skip-cert-verify: false
    udp: true

  # 更多节点...
  - name: 🇸🇬 新加坡节点01
    type: ss
    server: sg01.example.com
    port: 8388
    cipher: aes-256-gcm
    password: your-password
    udp: true

  - name: 🇬🇧 英国节点01
    type: ss
    server: uk01.example.com
    port: 8388
    cipher: aes-256-gcm
    password: your-password
    udp: true

# 代理组配置 - Best Practice
proxy-groups:
  # 主选择节点 - 开发场景优化
  - name: 🔰 选择节点
    type: select
    proxies:
      - 🇬🇧 英国节点01  # GitHub/Anthropic API 最优
      - 🇺🇲 美国节点01  # 美国服务最优
      - 🇸🇬 新加坡节点01  # 亚太平衡
      - 🇯🇵 日本节点01  # 低延迟
      - 🇭🇰 香港节点01  # 国内访问最优
      - DIRECT

  # AI/API 专用组
  - name: 🤖 AI服务
    type: select
    proxies:
      - 🇬🇧 英国节点01  # Anthropic 最优
      - 🇺🇲 美国节点01  # OpenAI 最优
      - 🇸🇬 新加坡节点01  # 亚太 CDN
      - 🔰 选择节点

  # GitHub 专用组
  - name: 🐙 GitHub
    type: select
    proxies:
      - 🇬🇧 英国节点01
      - 🇺🇲 美国节点01
      - 🇸🇬 新加坡节点01
      - 🔰 选择节点

  # 自动选择（延迟最低）
  - name: 🚀 自动选择
    type: url-test
    proxies:
      - 🇭🇰 香港节点01
      - 🇯🇵 日本节点01
      - 🇸🇬 新加坡节点01
    url: 'http://www.gstatic.com/generate_204'
    interval: 300

  # 故障转移
  - name: 🔄 故障转移
    type: fallback
    proxies:
      - 🇬🇧 英国节点01
      - 🇺🇲 美国节点01
      - 🇸🇬 新加坡节点01
    url: 'http://www.gstatic.com/generate_204'
    interval: 300

  # 国内网站
  - name: 🇨🇳 国内网站
    type: select
    proxies:
      - DIRECT
      - 🔰 选择节点

  # 广告拦截
  - name: 🛑 拦截广告
    type: select
    proxies:
      - REJECT
      - DIRECT

  # 漏网之鱼
  - name: 🐟 漏网之鱼
    type: select
    proxies:
      - 🔰 选择节点
      - DIRECT

# 分流规则 - Best Practice
rules:
  # AI 服务
  - DOMAIN-SUFFIX,anthropic.com,🤖 AI服务
  - DOMAIN-SUFFIX,claude.ai,🤖 AI服务
  - DOMAIN-SUFFIX,openai.com,🤖 AI服务
  - DOMAIN-KEYWORD,openai,🤖 AI服务
  - DOMAIN-KEYWORD,anthropic,🤖 AI服务

  # GitHub
  - DOMAIN-SUFFIX,github.com,🐙 GitHub
  - DOMAIN-SUFFIX,githubusercontent.com,🐙 GitHub
  - DOMAIN-SUFFIX,github.io,🐙 GitHub
  - DOMAIN-SUFFIX,githubassets.com,🐙 GitHub

  # 广告拦截
  - DOMAIN-SUFFIX,doubleclick.net,🛑 拦截广告
  - DOMAIN-KEYWORD,adservice,🛑 拦截广告
  - DOMAIN-KEYWORD,analytics,🛑 拦截广告

  # 国内网站
  - DOMAIN-SUFFIX,cn,🇨🇳 国内网站
  - DOMAIN-KEYWORD,baidu,🇨🇳 国内网站
  - GEOIP,CN,🇨🇳 国内网站

  # 局域网
  - IP-CIDR,192.168.0.0/16,DIRECT
  - IP-CIDR,10.0.0.0/8,DIRECT
  - IP-CIDR,172.16.0.0/12,DIRECT
  - IP-CIDR,127.0.0.0/8,DIRECT

  # 最终规则
  - MATCH,🐟 漏网之鱼
```

## 节点类型说明

### Shadowsocks (SS)

```yaml
- name: 节点名称
  type: ss
  server: 服务器地址
  port: 端口
  cipher: 加密方式  # aes-256-gcm, chacha20-ietf-poly1305 等
  password: 密码
  udp: true  # 是否启用 UDP
```

### VMess

```yaml
- name: 节点名称
  type: vmess
  server: 服务器地址
  port: 端口
  uuid: UUID
  alterId: 0  # 推荐使用 0
  cipher: auto  # auto, aes-128-gcm, chacha20-poly1305 等
  tls: true  # 是否启用 TLS
  skip-cert-verify: false  # 是否跳过证书验证
  network: ws  # 传输协议：tcp, ws, h2, grpc
  ws-opts:  # WebSocket 选项
    path: /path
    headers:
      Host: example.com
  udp: true
```

### Trojan

```yaml
- name: 节点名称
  type: trojan
  server: 服务器地址
  port: 443
  password: 密码
  sni: 服务器域名  # SNI
  skip-cert-verify: false
  udp: true
```

### VLESS

```yaml
- name: 节点名称
  type: vless
  server: 服务器地址
  port: 443
  uuid: UUID
  tls: true
  skip-cert-verify: false
  network: ws
  ws-opts:
    path: /path
  udp: true
```

## 代理组类型说明

### select（手动选择）

```yaml
- name: 🔰 选择节点
  type: select
  proxies:
    - 节点1
    - 节点2
    - DIRECT
```

### url-test（自动选择延迟最低）

```yaml
- name: 🚀 自动选择
  type: url-test
  proxies:
    - 节点1
    - 节点2
  url: 'http://www.gstatic.com/generate_204'
  interval: 300  # 测试间隔（秒）
  tolerance: 50  # 容差（毫秒）
```

### fallback（故障转移）

```yaml
- name: 🔄 故障转移
  type: fallback
  proxies:
    - 节点1
    - 节点2
  url: 'http://www.gstatic.com/generate_204'
  interval: 300
```

### load-balance（负载均衡）

```yaml
- name: ⚖️ 负载均衡
  type: load-balance
  proxies:
    - 节点1
    - 节点2
  url: 'http://www.gstatic.com/generate_204'
  interval: 300
  strategy: consistent-hashing  # 策略：consistent-hashing, round-robin
```

## 规则类型说明

```yaml
# 域名规则
- DOMAIN,example.com,PROXY  # 完整匹配
- DOMAIN-SUFFIX,example.com,PROXY  # 后缀匹配
- DOMAIN-KEYWORD,example,PROXY  # 关键词匹配

# IP 规则
- IP-CIDR,192.168.0.0/16,DIRECT  # IP 段匹配
- IP-CIDR6,2001:db8::/32,DIRECT  # IPv6 段匹配
- GEOIP,CN,DIRECT  # 地理位置匹配

# 端口规则
- SRC-PORT,80,DIRECT  # 源端口
- DST-PORT,80,PROXY  # 目标端口

# 进程规则（仅部分平台支持）
- PROCESS-NAME,curl,PROXY

# 最终规则
- MATCH,PROXY  # 匹配所有
```

## 如何使用此示例

1. **复制模板**
   ```bash
   cp config/mihomo-template.yaml /etc/mihomo/config.yaml
   ```

2. **编辑配置**
   ```bash
   nano /etc/mihomo/config.yaml
   ```

3. **添加你的节点**
   - 在 `proxies:` 部分添加节点
   - 在 `proxy-groups:` 中引用节点名称

4. **验证配置**
   ```bash
   mihomo -f /etc/mihomo/config.yaml -t
   ```

5. **重启服务**
   ```bash
   clash restart
   ```

## 获取节点信息

### 从订阅链接

如果你有订阅链接，可以直接下载：

```bash
curl -o config.yaml "你的订阅链接"
```

### 从服务商

大多数代理服务商提供：
- 订阅链接（推荐）
- 节点配置信息
- 配置文件下载

### 手动配置

如果你有服务器，可以自己搭建：
- [Shadowsocks](https://github.com/shadowsocks)
- [V2Ray](https://github.com/v2fly/v2ray-core)
- [Trojan](https://github.com/trojan-gfw/trojan)

## 常见问题

### Q: 如何测试节点是否可用？

```bash
# 使用 clash 测试
clash test

# 手动测试
curl -x socks5://127.0.0.1:7891 https://www.google.com
```

### Q: 如何查看当前使用的节点？

访问控制面板：http://127.0.0.1:9090

### Q: 配置修改后需要重启吗？

是的，修改配置后需要重启服务：
```bash
clash restart
```

### Q: 如何添加自定义规则？

在 `rules:` 部分添加规则，注意顺序（从上到下匹配）。
