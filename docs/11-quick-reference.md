# 第11章：快速参考与最佳实践

> **导航**: [← 第10章](10-resources.md) | [返回目录](../README.md)

---

## 目录

- [11.1 命令速查](#111-命令速查)
- [11.2 配置模板](#112-配置模板)
- [11.3 故障排查](#113-故障排查)
- [11.4 性能优化](#114-性能优化)
- [11.5 最佳实践](#115-最佳实践)
- [11.6 常见问题FAQ](#116-常见问题faq)

---

## 11.1 命令速查

### 11.1.1 Claude Code 基础命令

```bash
# 启动交互式会话
claude code

# 执行单个任务
claude code "你的任务描述"

# 使用特定 Subagent
claude code --subagent code-reviewer "审查代码"

# 启用 MCP 服务器
claude code --mcp ai-testing "生成测试"

# 查看帮助
claude code --help

# 查看版本
claude code --version

# 列出已安装的 Subagents
claude code --list-agents

# 列出可用的 MCP 服务器
claude code --list-mcp
```

### 11.1.2 Gemini CLI 命令

```bash
# 交互式会话
gemini

# 执行任务
gemini "任务描述"

# 使用图片输入
gemini --image design.png "根据设计稿生成代码"

# 启用搜索
gemini --search "使用最新的 React 19 特性"

# 指定模型
gemini --model gemini-2.0-flash-exp "任务"

# 查看配置
gemini --config
```

### 11.1.3 Codex 命令

```bash
# 交互式会话
codex

# 执行任务
codex "任务描述"

# 云端委托
codex delegate "长时间任务"

# 指定模型
codex --model gpt-4o "任务"

# 查看运行中的任务
codex list

# 取消任务
codex cancel <task-id>
```

### 11.1.4 Git 集成命令

```bash
# 智能 commit message
claude code "为当前变更生成 commit message"
git add .
git commit -m "$(claude code --quick 'commit message')"

# 创建 PR
claude code "基于当前分支创建 PR"

# 代码审查
claude code "审查这个 PR" --pr-number 123
```

---

## 11.2 配置模板

### 11.2.1 Claude Code 配置

#### ~/.claude/config.json

```json
{
  "apiKey": "${ANTHROPIC_API_KEY}",
  "model": "claude-sonnet-4-5",
  "maxTokens": 200000,
  "temperature": 0.7,

  "mcpServers": {
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    },
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      }
    },
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    }
  },

  "defaultSubagent": "developer",

  "hooks": {
    "beforeExecute": "~/.claude/hooks/before-execute.sh",
    "afterExecute": "~/.claude/hooks/after-execute.sh",
    "onError": "~/.claude/hooks/on-error.sh"
  }
}
```

### 11.2.2 项目级 CLAUDE.md

```markdown
# Project: [项目名称]

## 概述
[一句话描述项目]

## 技术栈
- **前端**: Next.js 14, React 18, TailwindCSS 3
- **后端**: Express 4, TypeScript 5
- **数据库**: PostgreSQL 15, Prisma ORM
- **测试**: Jest 29, Playwright
- **部署**: Vercel (前端), AWS ECS (后端)

## 架构原则
1. **Clean Architecture**: Domain → Application → Infrastructure
2. **TDD**: 测试先行
3. **Type Safety**: 100% TypeScript

## 代码规范
- ESLint + Prettier
- 文件命名: kebab-case
- 组件命名: PascalCase
- 函数命名: camelCase
- 提交信息: Conventional Commits

## 目录结构
\```
src/
├── domain/          # 业务逻辑
├── application/     # 用例
├── infrastructure/  # 基础设施
└── presentation/    # 表示层
\```

## 当前工作
- [x] 用户认证
- [ ] 商品管理
- [ ] 订单系统

## 重要文件
- `/docs/architecture.md` - 架构文档
- `/docs/api.md` - API 规范
- `/prisma/schema.prisma` - 数据模型

## AI 工具指南

### Claude Code
- 复杂任务、架构设计
- 使用 Subagents: architect, developer, test-engineer

### Gemini CLI
- 日常编码、快速原型
- 利用长上下文特性

### 注意事项
- 所有 API 必须包含错误处理
- 敏感数据使用环境变量
- 新功能需要单元测试
```

### 11.2.3 Hooks 配置

#### ~/.claude/hooks/before-execute.sh

```bash
#!/bin/bash
# 执行前检查

set -e

echo "🔍 Pre-execution checks..."

# 检查是否在 git 仓库中
if ! git rev-parse --git-dir > /dev/null 2>&1; then
    echo "⚠️  Not in a git repository"
fi

# 检查是否有未提交的变更
if [ -n "$(git status --porcelain)" ]; then
    echo "⚠️  You have uncommitted changes"
    git status --short
fi

# 检查分支
BRANCH=$(git branch --show-current)
echo "📍 Current branch: $BRANCH"

if [ "$BRANCH" = "main" ] || [ "$BRANCH" = "master" ]; then
    echo "⚠️  Warning: You're on $BRANCH branch"
    read -p "Continue? (y/N) " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

echo "✅ Pre-checks passed"
```

#### ~/.claude/hooks/after-execute.sh

```bash
#!/bin/bash
# 执行后操作

set -e

echo "📊 Post-execution tasks..."

# 运行 linter
if [ -f "package.json" ]; then
    echo "Running ESLint..."
    npm run lint --if-present || echo "No lint script"
fi

# 格式化代码
if command -v prettier &> /dev/null; then
    echo "Running Prettier..."
    prettier --write "src/**/*.{js,ts,jsx,tsx}" || true
fi

# 运行测试
if [ -f "package.json" ] && grep -q "\"test\"" package.json; then
    echo "Running tests..."
    npm test || echo "⚠️  Tests failed"
fi

echo "✅ Post-execution complete"
```

### 11.2.4 MCP 配置集合

```json
{
  "mcpServers": {
    // ===== 测试 =====
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"],
      "description": "自动化测试生成"
    },

    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "playwright-mcp"],
      "description": "浏览器自动化"
    },

    // ===== 项目管理 =====
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "${GITHUB_TOKEN}"
      },
      "description": "GitHub 集成"
    },

    "linear": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-linear"],
      "env": {
        "LINEAR_API_KEY": "${LINEAR_API_KEY}"
      },
      "description": "Linear 任务管理"
    },

    // ===== 文档 =====
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"],
      "description": "文档查询"
    },

    // ===== 数据库 =====
    "postgres": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "postgres-mcp"],
      "env": {
        "DATABASE_URL": "${DATABASE_URL}"
      },
      "description": "PostgreSQL 操作"
    },

    // ===== 云服务 =====
    "aws": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "aws-mcp"],
      "env": {
        "AWS_ACCESS_KEY_ID": "${AWS_ACCESS_KEY_ID}",
        "AWS_SECRET_ACCESS_KEY": "${AWS_SECRET_ACCESS_KEY}",
        "AWS_REGION": "us-east-1"
      },
      "description": "AWS 服务集成"
    }
  }
}
```

---

## 11.3 故障排查

### 11.3.1 常见错误及解决方案

#### 错误1：API Key 无效

```
Error: Invalid API Key
```

**解决方案**:
```bash
# 检查环境变量
echo $ANTHROPIC_API_KEY
echo $OPENAI_API_KEY
echo $GOOGLE_API_KEY

# 重新设置
export ANTHROPIC_API_KEY="sk-ant-..."
export OPENAI_API_KEY="sk-..."
export GOOGLE_API_KEY="AIza..."

# 或写入配置文件
cat > ~/.claude/config.json << 'EOF'
{
  "apiKey": "your-api-key"
}
EOF
```

#### 错误2：MCP 服务器连接失败

```
Error: Failed to connect to MCP server 'ai-testing'
```

**解决方案**:
```bash
# 测试 MCP 命令是否可执行
npx -y ai-testing-mcp --version

# 检查配置
claude code --list-mcp

# 重新安装
npm cache clean --force
npx -y ai-testing-mcp
```

#### 错误3：Token 限制超出

```
Error: Maximum tokens exceeded (250000 > 200000)
```

**解决方案**:
```json
// 增加 maxTokens 配置
{
  "maxTokens": 300000
}

// 或分批处理任务
```

#### 错误4：Subagent 未找到

```
Error: Subagent 'code-reviewer' not found
```

**解决方案**:
```bash
# 检查 Subagent 目录
ls ~/.claude/agents/

# 安装 Subagent
git clone https://github.com/davepoon/claude-code-subagents-collection.git
cp claude-code-subagents-collection/subagents/*.md ~/.claude/agents/

# 验证
claude code --list-agents
```

### 11.3.2 调试技巧

```bash
# 启用调试模式
export CLAUDE_DEBUG=1
claude code "任务"

# 查看详细日志
claude code --verbose "任务"

# 保存会话历史
claude code --save-session session.json "任务"

# 重放会话
claude code --replay session.json
```

### 11.3.3 日志位置

```bash
# Claude Code 日志
~/.claude/logs/

# 最近的日志
tail -f ~/.claude/logs/latest.log

# 错误日志
grep ERROR ~/.claude/logs/*.log

# MCP 日志
~/.claude/logs/mcp/
```

---

## 11.4 性能优化

### 11.4.1 减少 Token 消耗

#### 技巧1：精简上下文

```bash
# ❌ 不好：包含大量不必要的文件
claude code "重构整个项目"

# ✅ 好：指定具体文件
claude code "重构 src/components/Cart.tsx"
```

#### 技巧2：使用 .claudeignore

```
# .claudeignore
node_modules/
dist/
build/
.next/
coverage/
*.log
*.lock
.env
```

#### 技巧3：分步执行

```bash
# ❌ 不好：一次性大任务
claude code "完整开发用户系统（认证、授权、个人资料、设置）"

# ✅ 好：分步执行
claude code "第1步：实现用户认证"
claude code "第2步：实现用户授权"
claude code "第3步：实现个人资料"
```

### 11.4.2 加速执行

#### 技巧1：使用缓存

```json
{
  "cache": {
    "enabled": true,
    "ttl": 3600
  }
}
```

#### 技巧2：并行执行

```bash
# 使用 GNU parallel
parallel claude code ::: \
    "重构 src/frontend/" \
    "重构 src/backend/" \
    "生成测试"
```

#### 技巧3：选择合适的模型

```bash
# 简单任务：使用 Haiku（快速、便宜）
claude code --model claude-haiku "简单重构"

# 复杂任务：使用 Sonnet（平衡）
claude code --model claude-sonnet-4-5 "架构设计"

# 超复杂任务：使用 Opus（最强）
claude code --model claude-opus "复杂系统设计"
```

### 11.4.3 成本优化

```bash
# 策略1：混合使用免费/付费工具
gemini "日常任务（70%）"  # 免费
claude code "复杂任务（30%）"  # 付费

# 策略2：监控使用量
claude code --usage  # 查看本月使用量

# 策略3：设置预算
{
  "budget": {
    "monthly": 100.00,
    "alert": 80.00
  }
}
```

---

## 11.5 最佳实践

### 11.5.1 项目设置

#### ✅ 推荐的项目结构

```
my-project/
├── .claude/
│   ├── CLAUDE.md           # 项目上下文
│   ├── config.json         # 项目级配置
│   └── agents/             # 项目专用 Subagents
├── .claudeignore          # 排除文件
├── .github/
│   └── workflows/
│       └── ai-review.yml   # AI 代码审查
└── docs/
    ├── architecture.md
    └── api.md
```

### 11.5.2 工作流建议

#### 日常开发流程

```
1. 更新 CLAUDE.md（记录当前任务）
   ↓
2. 使用 Claude Code 或 Gemini 开发
   ↓
3. 运行 Pre-commit Hook（自动审查）
   ↓
4. 提交代码
   ↓
5. CI/CD 自动审查和测试
   ↓
6. 创建 PR（AI 自动审查）
   ↓
7. 人工审查和合并
```

### 11.5.3 团队协作

#### 统一配置

```bash
# 1. 创建团队配置仓库
git init ai-config
cd ai-config

# 2. 添加共享配置
mkdir -p .claude/{agents,skills,commands}
# ... 添加文件

# 3. 团队成员克隆
git clone https://github.com/your-org/ai-config.git
ln -s ~/ai-config/.claude ~/.claude
```

#### 代码审查约定

```markdown
# TEAM_CONVENTIONS.md

## AI 工具使用约定

### 何时使用 AI 审查
- ✅ 所有 PR 自动触发 Gemini 快速审查
- ✅ Critical PR 使用 Claude 深度审查
- ❌ 不能完全依赖 AI，必须人工审核

### Subagent 使用规范
- `code-reviewer`: 安全和性能审查
- `test-engineer`: 测试生成
- `architect`: 重大架构变更

### CLAUDE.md 更新规则
- 每个新功能完成后更新
- 使用 `[CLAUDE]` 前缀提交
```

### 11.5.4 安全最佳实践

```bash
# ✅ 好的做法
export ANTHROPIC_API_KEY="$(cat ~/.secrets/anthropic)"  # 从安全文件读取
echo "*.env" >> .gitignore  # 排除敏感文件
chmod 600 ~/.claude/config.json  # 限制配置文件权限

# ❌ 坏的做法
export ANTHROPIC_API_KEY="sk-ant-..."  # 硬编码
git add .env  # 提交敏感文件
chmod 777 ~/.claude/  # 过度开放权限
```

---

## 11.6 常见问题FAQ

### Q1: Claude Code vs Cursor，应该选哪个？

**A**: 两者互补使用最佳
- **Cursor**: IDE 内快速编码、实时补全
- **Claude Code**: 复杂任务、自主执行、MCP 集成

推荐配对：`Cursor（日常70%） + Claude Code（复杂30%）`

### Q2: 如何降低 AI 工具成本？

**A**: 三个策略
1. **混合使用**: Gemini（免费）70% + Claude（付费）30%
2. **精简上下文**: 使用 `.claudeignore` 排除无关文件
3. **选择合适模型**: 简单任务用 Haiku，复杂任务用 Sonnet

### Q3: MCP 服务器如何选择？

**A**: 按需安装，推荐优先级：
1. **ai-testing-mcp** - 测试自动化（必装）
2. **github-mcp** - PR 管理
3. **context7-mcp** - 文档查询
4. **linear-mcp** - 任务管理（可选）

### Q4: Subagent 太多，如何管理？

**A**: 分类管理
```
~/.claude/agents/
├── core/           # 核心 Subagents（必需）
├── optional/       # 可选 Subagents
└── project/        # 项目专用
```

### Q5: 如何让 AI 生成的代码更符合项目规范？

**A**: 完善 CLAUDE.md
- 明确技术栈版本
- 详细代码规范（ESLint 配置）
- 架构原则（Clean Architecture 等）
- 提供示例代码

### Q6: AI 生成的代码质量不稳定？

**A**: 分层审查
1. Gemini 快速审查（免费）
2. Claude 深度审查（付费）
3. 人工最终审核（必须）

### Q7: 如何处理 AI 生成的错误代码？

**A**: 迭代修复
```bash
# 1. 分析错误
claude code "分析这个错误：[错误信息]"

# 2. 修复
claude code "修复 src/file.ts 中的错误"

# 3. 验证
npm test

# 4. 如果还有问题，换工具
gemini "重新实现 src/file.ts"
```

### Q8: 云端自动化值得投入吗？

**A**: 看团队规模
- **1-2人**: 不建议（配置成本高）
- **3-10人**: 推荐（效率提升明显）
- **10+人**: 必须（ROI 高）

### Q9: 如何学习 AI 编程工具？

**A**: 三步走
1. **第1周**: 阅读本指南第1-4章，理解基础
2. **第2周**: 配置工具，完成第5章的 scaffolding 项目
3. **第3周**: 应用到实际项目，参考第8-9章

### Q10: 遇到问题如何获取帮助？

**A**: 资源优先级
1. **官方文档**: https://docs.claude.ai/claude-code
2. **GitHub Issues**: 搜索类似问题
3. **Discord 社区**: https://discord.gg/claude-code
4. **本指南**: 第10章资源大全

---

## 📌 打印版速查卡

### 最常用命令（贴在桌面）

```bash
# Claude Code
claude code "任务"                    # 基础执行
claude code --subagent X "任务"       # 使用 Subagent
claude code --list-agents             # 列出 Subagents

# Gemini CLI
gemini "任务"                         # 免费执行
gemini --search "任务"                # 联网搜索

# Codex
codex delegate "长时间任务"           # 云端委托

# 混合使用
gemini "初稿" && claude code "精修"   # 成本优化
```

### 配置文件位置

```
~/.claude/config.json         # Claude 全局配置
~/.claude/agents/             # Subagents
~/.claude/skills/             # Skills
~/.claude/commands/           # Commands
~/.gemini/config.json         # Gemini 配置
~/.codex/config.json          # Codex 配置
```

### 紧急故障处理

```bash
# 1. 检查 API Key
echo $ANTHROPIC_API_KEY

# 2. 重新安装
npm install -g claude-code

# 3. 清除缓存
rm -rf ~/.claude/cache/

# 4. 查看日志
tail -f ~/.claude/logs/latest.log
```

---

## 🎉 完成！

恭喜你完成了《AI 编程工具完全指南》的学习！

### 下一步建议

1. ⭐ **收藏本指南**: 作为日常参考
2. 🛠️ **配置工具**: 参考第2章和本章模板
3. 🚀 **开始实践**: 用第5章的 scaffolding 创建第一个项目
4. 💬 **加入社区**: Discord、GitHub Discussions
5. 🔄 **持续学习**: 关注工具更新和社区最佳实践

### 反馈与贡献

- **GitHub Issues**: 报告错误或建议改进
- **Pull Requests**: 贡献案例或资源
- **讨论**: 分享使用经验

---

**感谢阅读！祝你的 AI 编程之旅顺利！** 🚀

---

> **快速链接**: [返回目录](../README.md) | [第1章](01-cli-vs-ide.md) | [第10章](10-resources.md)
