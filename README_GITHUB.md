# 如何创建 GitHub 远程仓库

## 方法 1：使用 GitHub Web 界面（推荐）

### 步骤 1：创建新仓库

1. 访问 [GitHub](https://github.com)
2. 点击右上角的 `+` 号，选择 `New repository`
3. 填写仓库信息：
   - **Repository name**: `proxy-setup`
   - **Description**: `Mihomo 代理自动部署工具 - 一键安装配置，Best Practice 节点优先级`
   - **Visibility**: 选择 `Public`（公开）或 `Private`（私有）
   - **不要**勾选 "Initialize this repository with a README"（我们已经有了）
4. 点击 `Create repository`

### 步骤 2：关联本地仓库

在你的服务器上执行：

```bash
cd /opt/proxy-setup

# 添加远程仓库
git remote add origin https://github.com/YOUR_USERNAME/proxy-setup.git

# 或者使用 SSH（推荐）
git remote add origin git@github.com:YOUR_USERNAME/proxy-setup.git

# 推送代码
git branch -M main
git push -u origin main
```

### 步骤 3：验证

访问 `https://github.com/YOUR_USERNAME/proxy-setup` 查看你的仓库。

## 方法 2：使用 GitHub CLI

### 安装 GitHub CLI

```bash
# Ubuntu/Debian
curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg | sudo dd of=/usr/share/keyrings/githubcli-archive-keyring.gpg
echo "deb [arch=$(dpkg --print-architecture) signed-by=/usr/share/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" | sudo tee /etc/apt/sources.list.d/github-cli.list > /dev/null
sudo apt update
sudo apt install gh

# CentOS/RHEL
sudo dnf install 'dnf-command(config-manager)'
sudo dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo
sudo dnf install gh
```

### 创建仓库

```bash
cd /opt/proxy-setup

# 登录 GitHub
gh auth login

# 创建仓库并推送
gh repo create proxy-setup --public --source=. --remote=origin --push

# 或者创建私有仓库
gh repo create proxy-setup --private --source=. --remote=origin --push
```

## 方法 3：使用 Git 命令行

如果你已经在 GitHub 上创建了空仓库：

```bash
cd /opt/proxy-setup

# 添加远程仓库
git remote add origin https://github.com/YOUR_USERNAME/proxy-setup.git

# 推送代码
git push -u origin main
```

## SSH 密钥配置（推荐）

使用 SSH 可以避免每次都输入密码。

### 生成 SSH 密钥

```bash
# 生成新的 SSH 密钥
ssh-keygen -t ed25519 -C "your_email@example.com"

# 启动 ssh-agent
eval "$(ssh-agent -s)"

# 添加密钥
ssh-add ~/.ssh/id_ed25519

# 查看公钥
cat ~/.ssh/id_ed25519.pub
```

### 添加到 GitHub

1. 复制公钥内容
2. 访问 GitHub Settings > SSH and GPG keys
3. 点击 `New SSH key`
4. 粘贴公钥，保存

### 测试连接

```bash
ssh -T git@github.com
```

## 更新 README 中的链接

创建仓库后，记得更新以下文件中的链接：

1. **README.md**
   ```bash
   sed -i 's/YOUR_USERNAME/你的GitHub用户名/g' README.md
   ```

2. **QUICK_START.md**
   ```bash
   sed -i 's/YOUR_USERNAME/你的GitHub用户名/g' QUICK_START.md
   ```

3. **docs/config-guide.md**
   ```bash
   sed -i 's/YOUR_USERNAME/你的GitHub用户名/g' docs/config-guide.md
   ```

然后提交更改：

```bash
git add .
git commit -m "docs: update GitHub username in documentation"
git push
```

## 仓库设置建议

### 1. 添加 Topics

在仓库页面点击设置图标，添加相关标签：
- `proxy`
- `clash`
- `mihomo`
- `vpn`
- `linux`
- `automation`
- `deployment`

### 2. 设置 About

添加仓库描述和网站链接。

### 3. 启用 Issues

Settings > Features > Issues（勾选）

### 4. 保护主分支

Settings > Branches > Add rule
- Branch name pattern: `main`
- 勾选 "Require pull request reviews before merging"

### 5. 添加 .gitattributes

```bash
cat > .gitattributes << 'EOF'
# Auto detect text files and perform LF normalization
* text=auto

# Shell scripts
*.sh text eol=lf

# YAML files
*.yaml text eol=lf
*.yml text eol=lf

# Markdown files
*.md text eol=lf
