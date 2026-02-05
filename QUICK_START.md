# 快速开始指南

## 5 分钟快速部署

### 前提条件

- Linux 系统（Ubuntu/Debian/CentOS）
- root 权限
- 代理订阅链接（从你的代理服务商获取）

### 步骤 1：克隆仓库

```bash
git clone https://github.com/YOUR_USERNAME/proxy-setup.git
cd proxy-setup
```

### 步骤 2：运行安装脚本

```bash
# 使用订阅链接安装（推荐）
sudo ./install.sh --subscription "你的订阅链接"
```

### 步骤 3：验证安装

```bash
# 查看状态
clash status

# 测试连接
clash test
```

### 步骤 4：配置环境变量

```bash
# 重新加载环境变量
source /etc/profile.d/mihomo-proxy.sh
source ~/.bashrc

# 验证
echo $HTTP_PROXY
```

### 完成！

现在你可以：
- 使用 `clash` 命令管理代理
- 访问控制面板：http://127.0.0.1:9090
- 所有终端命令自动使用代理

## 常用命令

```bash
clash              # 查看状态
clash restart      # 重启服务
clash logs         # 查看日志
clash test         # 测试连接
```

## 下一步

- 阅读 [完整文档](README.md)
- 了解 [节点优先级配置](docs/best-practices.md)
- 查看 [故障排查](docs/troubleshooting.md)

## 需要帮助？

- 查看 [配置指南](docs/config-guide.md)
- 查看 [配置示例](docs/config-example.md)
- 提交 [Issue](https://github.com/YOUR_USERNAME/proxy-setup/issues)
