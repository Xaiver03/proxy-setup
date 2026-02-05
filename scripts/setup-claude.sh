#!/bin/bash

# Claude Code 环境配置脚本

set -e

BASHRC_FILE="$HOME/.bashrc"

echo "🔧 配置 Claude Code 环境..."

# 检查是否已经配置
if grep -q "Claude Code version lock" "$BASHRC_FILE" 2>/dev/null; then
    echo "✓ Claude Code 配置已存在，跳过"
    exit 0
fi

# 添加配置到 .bashrc
cat >> "$BASHRC_FILE" << 'EOF'

# Disable Claude Code auto-updates
export DISABLE_AUTOUPDATER=1

# Claude Code version lock to 2.0.32
claude() {
    local REQUIRED_VERSION="2.0.32"
    local CURRENT_VERSION=$(command claude --version 2>/dev/null | grep -oP '\d+\.\d+\.\d+' | head -1)

    if [ "$CURRENT_VERSION" != "$REQUIRED_VERSION" ]; then
        echo "⚠️  Claude Code version mismatch: $CURRENT_VERSION → $REQUIRED_VERSION" >&2
        echo "🔄 Reinstalling version $REQUIRED_VERSION..." >&2
        npm install -g @anthropic-ai/claude-code@$REQUIRED_VERSION >&2

        if [ $? -eq 0 ]; then
            echo "✅ Version restored to $REQUIRED_VERSION" >&2
        else
            echo "❌ Failed to restore version. Please run: npm install -g @anthropic-ai/claude-code@$REQUIRED_VERSION" >&2
            return 1
        fi
    fi

    command claude "$@"
}
EOF

echo "✅ Claude Code 配置完成"
echo "💡 请运行 'source ~/.bashrc' 或重新登录以使配置生效"
