# Mihomo 代理节点优先级最佳实践

## 概述

根据不同的使用场景，合理配置代理节点的优先级可以显著提升网络体验。本文档详细说明了各种场景下的最佳实践。

## 节点选择原则

### 1. 延迟优先
- **适用场景**: 实时通信、游戏、SSH 连接
- **推荐顺序**: 香港 > 日本 > 新加坡 > 台湾 > 美国 > 欧洲
- **原因**: 物理距离越近，延迟越低

### 2. 稳定性优先
- **适用场景**: 长时间下载、视频会议、直播
- **推荐顺序**: IEPL 专线 > 普通线路
- **原因**: IEPL 专线提供更稳定的连接质量

### 3. 服务器位置优先
- **适用场景**: 访问特定地区的服务
- **推荐顺序**: 根据目标服务器位置选择
- **原因**: 减少跨洲际传输，提升速度

## 场景化配置

### 开发场景（推荐默认配置）

```yaml
proxy-groups:
  - name: 🔰 选择节点
    type: select
    proxies:
      - 🇬🇧 英国节点  # GitHub/Anthropic API 最优
      - 🇺🇲 美国节点  # 美国服务最优
      - 🇸🇬 新加坡节点  # 亚太平衡
      - 🇯🇵 日本节点  # 低延迟
      - 🇭🇰 香港节点  # 国内访问最优
```

**理由**:
1. **英国节点优先**: GitHub 和 Anthropic (Claude) 的主要服务器在欧洲，英国节点访问最快
2. **美国节点次选**: 大部分开发工具和服务（npm, Docker Hub, AWS）在美国
3. **新加坡节点**: 亚太地区的 CDN 节点，平衡延迟和速度
4. **日本/香港**: 低延迟备选，适合国内开发者

### AI/API 服务场景

```yaml
proxy-groups:
  - name: 🤖 AI服务
    type: select
    proxies:
      - 🇬🇧 英国节点  # Anthropic Claude 最优
      - 🇺🇲 美国节点  # OpenAI 最优
      - 🇸🇬 新加坡节点  # 亚太 CDN
```

**服务器位置参考**:
- **Anthropic (Claude)**: 主要在欧洲（英国、爱尔兰）
- **OpenAI (ChatGPT)**: 主要在美国（加州、弗吉尼亚）
- **Google (Gemini)**: 全球分布，美国和新加坡较优
- **Cohere**: 主要在美国和加拿大

### GitHub 场景

```yaml
proxy-groups:
  - name: 🐙 GitHub
    type: select
    proxies:
      - 🇬🇧 英国节点  # GitHub 欧洲节点
      - 🇺🇲 美国节点  # GitHub 美国节点
      - 🇸🇬 新加坡节点  # GitHub 亚太节点
```

**GitHub CDN 分布**:
- **github.com**: 全球 CDN，但主要在美国和欧洲
- **raw.githubusercontent.com**: Fastly CDN，欧美节点较多
- **github.io**: GitHub Pages，全球分布

### 下载场景

```yaml
proxy-groups:
  - name: 📥 下载
    type: select
    proxies:
      - 🇯🇵 日本节点 | IEPL  # 低延迟高带宽
      - 🇭🇰 香港节点 | IEPL  # 国内最优
      - 🇸🇬 新加坡节点
      - DIRECT  # 国内资源直连
```

**优化建议**:
1. **优先 IEPL 专线**: 提供更高的带宽和稳定性
2. **选择倍率低的节点**: 如 x0.01 或 x0.1 的下载专用节点
3. **国内资源直连**: 阿里云、腾讯云等国内 CDN 直连更快

### 流媒体场景

#### Netflix
```yaml
- 🇺🇲 美国节点  # 内容最全
- 🇯🇵 日本节点  # 日本内容
- 🇸🇬 新加坡节点  # 亚太内容
```

#### YouTube
```yaml
- 🇭🇰 香港节点  # 延迟最低
- 🇯🇵 日本节点  # 4K 流畅
- 🇸🇬 新加坡节点  # 亚太 CDN
```

#### Bilibili/爱奇艺（港澳台内容）
```yaml
- 🇭🇰 香港节点  # 最优
- 🇨🇳 台湾节点  # 次选
```

### 游戏场景

#### Steam
```yaml
# 登录/社区
- 🇦🇷 阿根廷节点  # 低价区
- 🇹🇷 土耳其节点  # 低价区
- 🇷🇺 俄罗斯节点  # 低价区

# 下载
- DIRECT  # 国内 CDN 最快
```

#### 其他游戏
```yaml
- 🇭🇰 香港节点  # 延迟最低
- 🇯🇵 日本节点  # 日服游戏
- 🇸🇬 新加坡节点  # 东南亚服
```

## 节点类型说明

### IEPL 专线
- **特点**: 国际以太网专线，不经过 GFW
- **优势**: 延迟低、稳定性高、速度快
- **适用**: 下载、视频会议、实时通信
- **标识**: 通常标注 `IEPL` 或 `专线`

### 普通线路
- **特点**: 经过公网传输
- **优势**: 成本低、节点多
- **适用**: 一般浏览、API 调用
- **标识**: 无特殊标注

### 倍率节点
- **x0.01 / x0.1**: 下载专用，流量消耗极少
- **x0.5 / x0.8**: 平衡节点
- **x1**: 标准节点
- **x2**: 高倍率节点，流量消耗大

## 自动选择策略

### URL-Test（延迟测试）
```yaml
- name: 🚀 自动选择
  type: url-test
  proxies:
    - 🇭🇰 香港节点
    - 🇯🇵 日本节点
    - 🇸🇬 新加坡节点
  url: 'http://www.gstatic.com/generate_204'
  interval: 300
```

### Fallback（故障转移）
```yaml
- name: 🔄 故障转移
  type: fallback
  proxies:
    - 🇬🇧 英国节点
    - 🇺🇲 美国节点
    - 🇸🇬 新加坡节点
  url: 'http://www.gstatic.com/generate_204'
  interval: 300
```

### Load-Balance（负载均衡）
```yaml
- name: ⚖️ 负载均衡
  type: load-balance
  proxies:
    - 🇭🇰 香港节点
    - 🇯🇵 日本节点
    - 🇸🇬 新加坡节点
  url: 'http://www.gstatic.com/generate_204'
  interval: 300
```

## 分流规则优先级

```yaml
rules:
  # 1. 直连规则（最高优先级）
  - DOMAIN-SUFFIX,cn,DIRECT
  - GEOIP,CN,DIRECT

  # 2. 广告拦截
  - DOMAIN-KEYWORD,adservice,REJECT

  # 3. 特定服务规则
  - DOMAIN-SUFFIX,anthropic.com,🤖 AI服务
  - DOMAIN-SUFFIX,github.com,🐙 GitHub

  # 4. 通用代理规则
  - DOMAIN-KEYWORD,google,🔰 选择节点

  # 5. 漏网之鱼（最低优先级）
  - MATCH,🐟 漏网之鱼
```

## 性能优化建议

### 1. DNS 配置
```yaml
dns:
  enable: true
  enhanced-mode: fake-ip
  nameserver:
    - 223.5.5.5  # 阿里 DNS
    - 119.29.29.29  # 腾讯 DNS
  fallback:
    - tls://8.8.8.8:853  # Google DNS
    - tls://1.1.1.1:853  # Cloudflare DNS
```

### 2. 连接优化
```yaml
# 启用 TCP 并发
tcp-concurrent: true

# 启用统一延迟
unified-delay: true

# 启用 UDP
udp: true
```

### 3. 缓存优化
```yaml
# 启用 DNS 缓存
dns:
  enable: true
  cache-size: 4096
```

## 监控和调优

### 1. 延迟监控
```bash
# 使用 clash 命令测试
clash test

# 手动测试节点延迟
curl -x socks5://127.0.0.1:7891 -o /dev/null -s -w '%{time_total}\n' https://www.google.com
```

### 2. 流量监控
- 使用 Clash Dashboard: `http://127.0.0.1:9090`
- 查看实时连接和流量统计

### 3. 日志分析
```bash
# 查看实时日志
clash logs

# 分析连接模式
journalctl -u mihomo | grep "match"
```

## 常见问题

### Q: 为什么英国节点访问 GitHub 更快？
A: GitHub 的 CDN 在欧洲有大量节点，且英国到美国的海底光缆质量好，延迟低。

### Q: AI 服务应该用哪个节点？
A: Anthropic (Claude) 推荐英国节点，OpenAI 推荐美国节点，Google 推荐新加坡节点。

### Q: 下载大文件应该用什么节点？
A: 优先使用 IEPL 专线节点（日本/香港），或者倍率低的下载专用节点。

### Q: 如何判断节点质量？
A: 综合考虑：延迟（<100ms 优秀）、稳定性（丢包率<1%）、带宽（>10Mbps）。

## 总结

选择合适的代理节点需要综合考虑：
1. **使用场景**: 开发、下载、流媒体、游戏
2. **目标服务器位置**: 欧洲、美国、亚太
3. **网络质量**: IEPL 专线 > 普通线路
4. **成本考虑**: 倍率节点的流量消耗

建议根据实际使用情况，定期调整节点优先级，以获得最佳体验。
