# 贡献指南

感谢你考虑为这个项目做出贡献！

## 如何贡献

### 报告 Bug

如果你发现了 bug，请创建一个 Issue，并包含：

1. **问题描述**：清楚地描述问题
2. **复现步骤**：如何重现这个问题
3. **期望行为**：你期望发生什么
4. **实际行为**：实际发生了什么
5. **环境信息**：
   - 操作系统和版本
   - Mihomo 版本
   - 相关日志

### 提出新功能

如果你有新功能的想法：

1. 先创建一个 Issue 讨论
2. 说明功能的用途和价值
3. 如果可能，提供实现思路

### 提交代码

1. **Fork 仓库**
   ```bash
   # 在 GitHub 上 Fork 这个仓库
   git clone https://github.com/YOUR_USERNAME/proxy-setup.git
   cd proxy-setup
   ```

2. **创建分支**
   ```bash
   git checkout -b feature/your-feature-name
   # 或
   git checkout -b fix/your-bug-fix
   ```

3. **进行修改**
   - 遵循现有代码风格
   - 添加必要的注释
   - 更新相关文档

4. **测试修改**
   ```bash
   # 测试脚本语法
   bash -n install.sh
   bash -n scripts/clash
   
   # 如果可能，进行实际测试
   sudo ./install.sh --config config/mihomo-template.yaml
   ```

5. **提交更改**
   ```bash
   git add .
   git commit -m "feat: add new feature"
   # 或
   git commit -m "fix: fix bug description"
   ```

6. **推送到 GitHub**
   ```bash
   git push origin feature/your-feature-name
   ```

7. **创建 Pull Request**
   - 在 GitHub 上创建 PR
   - 清楚地描述你的更改
   - 关联相关的 Issue

## 代码规范

### Shell 脚本

- 使用 4 空格缩进
- 函数名使用 snake_case
- 变量名使用 UPPER_CASE（全局）或 lower_case（局部）
- 添加必要的错误处理
- 使用 `set -e` 确保错误时退出

示例：
```bash
#!/bin/bash
set -e

# 全局变量
INSTALL_DIR="/usr/local/bin"

# 函数
install_package() {
    local package_name=$1
    echo "Installing $package_name..."
    # 实现
}
```

### YAML 配置

- 使用 2 空格缩进
- 保持一致的格式
- 添加必要的注释

### Markdown 文档

- 使用清晰的标题层级
- 添加代码示例
- 保持简洁明了

## Commit 消息规范

使用 [Conventional Commits](https://www.conventionalcommits.org/) 格式：

```
<type>(<scope>): <subject>

<body>

<footer>
```

类型（type）：
- `feat`: 新功能
- `fix`: Bug 修复
- `docs`: 文档更新
- `style`: 代码格式（不影响功能）
- `refactor`: 重构
- `test`: 测试相关
- `chore`: 构建/工具相关

示例：
```
feat(install): add support for custom config path

- Add --config parameter to install script
- Update documentation
- Add validation for config file

Closes #123
```

## 开发环境设置

### 必需工具

- Git
- Bash 4.0+
- 文本编辑器（推荐 VS Code）

### 推荐工具

- [ShellCheck](https://www.shellcheck.net/) - Shell 脚本检查
- [yamllint](https://github.com/adrienverge/yamllint) - YAML 检查

### 本地测试

```bash
# 检查脚本语法
shellcheck install.sh scripts/*.sh

# 检查 YAML
yamllint config/*.yaml

# 测试安装（使用虚拟机或容器）
docker run -it --rm -v $(pwd):/workspace ubuntu:22.04 bash
cd /workspace
./install.sh
```

## 文档贡献

文档同样重要！你可以：

- 修正错别字
- 改进说明
- 添加示例
- 翻译文档

## 行为准则

- 尊重所有贡献者
- 保持友好和专业
- 接受建设性批评
- 关注项目的最佳利益

## 许可证

通过贡献代码，你同意你的贡献将在 MIT 许可证下发布。

## 问题？

如果你有任何问题，可以：

- 创建 Issue
- 发送邮件
- 在 PR 中提问

感谢你的贡献！🎉
