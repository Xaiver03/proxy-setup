# 故障排查指南

## 常见问题和解决方案

### 1. 服务无法启动

#### 症状
```bash
$ clash status
✗ 代理服务未运行
```

#### 排查步骤

**检查服务状态**
```bash
systemctl status mihomo
```

**查看错误日志**
```bash
journalctl -u mihomo -n 50 --no-pager
```

**常见原因和解决方案**

1. **配置文件错误**
   ```bash
   # 验证配置文件
   mihomo -f /etc/mihomo/config.yaml -t

   # 如果有错误，检查 YAML 语法
   # 常见错误：缩进不正确、引号不匹配
   ```

2. **端口被占用**
   ```bash
   # 检查端口占用
   netstat -tlnp | grep -E "7890|9090"

   # 如果被占用，停止占用进程或修改配置端口
   ```

3. **权限问题**
   ```bash
   # 检查文件权限
   ls -la /etc/mihomo/

   # 修复权限
   chown -R root:root /etc/mihomo
   chmod 644 /etc/mihomo/config.yaml
   ```

4. **二进制文件损坏**
   ```bash
   # 重新下载
   cd /opt/proxy-setup
   ./install.sh
   ```

### 2. 代理无法连接

#### 症状
```bash
$ clash test
✗ HTTP 代理连接测试失败
```

#### 排查步骤

**测试本地端口**
```bash
# 测试端口是否监听
curl -v http://127.0.0.1:9090

# 测试代理端口
curl -v -x http://127.0.0.1:7890 https://www.google.com
```

**检查防火墙**
```bash
# Ubuntu/Debian
sudo ufw status

# CentOS/RHEL
sudo firewall-cmd --list-all
```

**检查节点状态**
- 访问控制面板：http://127.0.0.1:9090
- 查看节点延迟和可用性
- 尝试切换其他节点

**检查网络连接**
```bash
# 测试 DNS 解析
nslookup google.com

# 测试网络连通性
ping -c 4 8.8.8.8
```

### 3. 订阅更新失败

#### 症状
```bash
$ ./install.sh --update --subscription "订阅链接"
✗ 订阅下载失败
```

#### 解决方案

1. **检查订阅链接**
   ```bash
   # 手动测试订阅链接
   curl -v "你的订阅链接"
   ```

2. **使用代理下载**
   ```bash
   # 如果订阅链接需要代理访问
   export https_proxy=http://127.0.0.1:7890
   curl "你的订阅链接"
   ```

3. **订阅链接过期**
   - 联系服务商获取新的订阅链接
   - 检查账号是否到期

### 4. 环境变量不生效

#### 症状
```bash
$ echo $HTTP_PROXY
# 没有输出
```

#### 解决方案

```bash
# 重新加载环境变量
source /etc/profile.d/mihomo-proxy.sh
source ~/.bashrc

# 或者重新登录
exit
# 重新登录
```

### 5. Claude Code 版本锁定失败

#### 症状
```bash
$ claude --version
# 版本不是 2.0.32
```

#### 解决方案

```bash
# 手动安装指定版本
npm install -g @anthropic-ai/claude-code@2.0.32

# 重新加载配置
source ~/.bashrc

# 验证
claude --version
```

### 6. 特定网站无法访问

#### 症状
某些网站无法通过代理访问

#### 排查步骤

1. **检查分流规则**
   ```bash
   # 查看配置文件中的规则
   grep -A 5 "rules:" /etc/mihomo/config.yaml
   ```

2. **查看实时日志**
   ```bash
   # 查看连接匹配的规则
   clash logs | grep "match"
   ```

3. **测试直连**
   ```bash
   # 临时切换到全局模式
   # 访问控制面板修改模式
   ```

4. **添加自定义规则**
   ```yaml
   # 编辑配置文件
   nano /etc/mihomo/config.yaml

   # 在 rules 部分添加
   - DOMAIN-SUFFIX,example.com,🔰 选择节点

   # 重启服务
   clash restart
   ```

### 7. 性能问题

#### 症状
- 网速慢
- 延迟高
- 连接不稳定

#### 优化方案

1. **选择更好的节点**
   ```bash
   # 测试所有节点延迟
   clash test

   # 在控制面板切换节点
   # http://127.0.0.1:9090
   ```

2. **优化 DNS 配置**
   ```yaml
   dns:
     enable: true
     enhanced-mode: fake-ip
     nameserver:
       - 223.5.5.5
       - 119.29.29.29
     fallback:
       - tls://8.8.8.8:853
   ```

3. **启用 TCP 并发**
   ```yaml
   tcp-concurrent: true
   unified-delay: true
   ```

4. **检查系统资源**
   ```bash
   # 查看 CPU 和内存使用
   top -p $(pgrep mihomo)

   # 查看网络连接数
   netstat -an | grep ESTABLISHED | wc -l
   ```

### 8. 日志文件过大

#### 症状
```bash
$ du -sh /var/log/journal/
10G    /var/log/journal/
```

#### 解决方案

```bash
# 清理旧日志
journalctl --vacuum-time=7d

# 限制日志大小
sudo nano /etc/systemd/journald.conf
# 添加或修改：
SystemMaxUse=500M

# 重启日志服务
sudo systemctl restart systemd-journald
```

### 9. 卸载问题

#### 完全卸载步骤

```bash
# 1. 停止服务
systemctl stop mihomo
systemctl disable mihomo

# 2. 删除文件
rm -rf /etc/mihomo
rm /usr/local/bin/mihomo
rm /usr/local/bin/clash
rm /etc/systemd/system/mihomo.service
rm /etc/profile.d/mihomo-proxy.sh

# 3. 清理环境变量
# 编辑 ~/.bashrc，删除相关配置
nano ~/.bashrc

# 4. 重载 systemd
systemctl daemon-reload

# 5. 清理日志
journalctl --vacuum-time=1d
```

### 10. 配置文件丢失

#### 恢复方案

1. **从备份恢复**
   ```bash
   cp /etc/mihomo/config.yaml.backup /etc/mihomo/config.yaml
   clash restart
   ```

2. **重新下载订阅**
   ```bash
   cd /opt/proxy-setup
   ./install.sh --update --subscription "你的订阅链接"
   ```

3. **使用模板重建**
   ```bash
   cp /opt/proxy-setup/config/mihomo-template.yaml /etc/mihomo/config.yaml
   # 手动添加节点
   nano /etc/mihomo/config.yaml
   clash restart
   ```

## 诊断命令速查

```bash
# 服务状态
systemctl status mihomo
clash status

# 查看日志
journalctl -u mihomo -f
clash logs

# 测试连接
clash test
curl -x http://127.0.0.1:7890 https://www.google.com

# 验证配置
mihomo -f /etc/mihomo/config.yaml -t

# 查看端口
netstat -tlnp | grep mihomo
ss -tlnp | grep mihomo

# 查看进程
ps aux | grep mihomo
top -p $(pgrep mihomo)

# 查看环境变量
env | grep -i proxy

# 重启服务
clash restart
systemctl restart mihomo
```

## 获取帮助

如果以上方法都无法解决问题：

1. **查看详细日志**
   ```bash
   journalctl -u mihomo -n 100 --no-pager > mihomo.log
   ```

2. **收集系统信息**
   ```bash
   uname -a > system-info.txt
   cat /etc/os-release >> system-info.txt
   mihomo -v >> system-info.txt
   ```

3. **提交 Issue**
   - 访问项目 GitHub 页面
   - 创建新 Issue
   - 附上日志和系统信息

4. **社区支持**
   - [Mihomo GitHub](https://github.com/MetaCubeX/mihomo)
   - [Clash 中文文档](https://clash.wiki/)
