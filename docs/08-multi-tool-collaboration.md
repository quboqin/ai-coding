# 第8章：多工具协同：构建高效AI开发工具链

> **导航**: [← 第7章](07-gemini-cli.md) | [返回目录](../README.md) | [第9章 →](09-cloud-automation.md)

---

## 目录

- [8.1 为什么需要多工具协同](#81-为什么需要多工具协同)
- [8.2 工具组合策略](#82-工具组合策略)
- [8.3 工具链推荐](#83-工具链推荐)
- [8.4 配置最佳实践](#84-配置最佳实践)
- [8.5 团队协作配置](#85-团队协作配置)
- [8.6 实战案例](#86-实战案例)
- [8.7 总结](#87-总结)

---

## 8.1 为什么需要多工具协同

### 8.1.1 单一工具的局限性

**现实**: 没有一个工具能完美满足所有需求

| 需求 | 最佳工具 | 原因 |
|------|---------|------|
| IDE 内快速补全 | Cursor | 低延迟、上下文感知 |
| 复杂任务自主执行 | Claude Code | Subagents、MCP |
| 云端长时间运行 | Codex | 原生支持 |
| 预算有限 | Gemini CLI | 免费层 |
| 代码审查 | Claude Sonnet | 推理能力强 |

**关键洞察**: 使用多工具就像使用多种编程语言——每个都有最佳场景。

### 8.1.2 多工具协同的优势

#### 优势1：成本优化

**场景**: 混合使用免费和付费工具

```
简单任务（70%） → Gemini CLI（免费）
复杂任务（20%） → Claude Code（按需付费）
云端任务（10%） → Codex（按需付费）

成本节省: 60-80%
```

#### 优势2：能力互补

```mermaid
graph TD
    A[开发任务] --> B{任务类型}
    B -->|快速补全| C[Cursor]
    B -->|复杂重构| D[Claude Code]
    B -->|云端运行| E[Codex]
    B -->|预算紧张| F[Gemini CLI]

    C --> G[工具协同]
    D --> G
    E --> G
    F --> G

    G --> H[最优结果]
```

#### 优势3：风险分散

**问题**: 单一工具故障会导致开发停滞

**解决方案**: 多工具备份

```bash
# 主工具（Claude Code）故障时
if ! claude code "任务"; then
    # 自动切换到备用工具
    gemini "任务"
fi
```

---

## 8.2 工具组合策略

### 8.2.1 策略1：分工协作（推荐）

**核心思想**: 每个工具负责最擅长的部分

#### 配置A：Cursor + Claude Code

**角色分工**:
```
Cursor（IDE）:
├─ 快速代码补全（日常编码 70%）
├─ 实时错误提示
└─ 小范围重构

Claude Code（CLI）:
├─ 复杂任务（架构设计 20%）
├─ 跨文件重构
├─ 测试生成（MCP）
└─ 文档生成
```

**实际工作流**:

```bash
# 1. 日常编码用 Cursor
# 在 VS Code 中编写代码，使用 Cursor 补全

# 2. 复杂任务切换到 Claude Code
$ claude code "重构整个 API 层，使用 Repository 模式"

# 3. 回到 Cursor 进行微调
# 在 VS Code 中调整细节
```

**成本估算**:
```
Cursor: $20/月（订阅）
Claude Code: $10-30/月（按使用量）
总成本: $30-50/月
```

#### 配置B：Gemini CLI + Claude Code

**角色分工**:
```
Gemini CLI（主力）:
├─ 日常编码（70%）- 免费
├─ 大型项目分析（长上下文）
└─ 最新技术栈（搜索能力）

Claude Code（精修）:
├─ 代码质量提升（20%）
├─ 复杂推理任务
└─ 测试自动化（MCP）
```

**成本估算**:
```
Gemini CLI: $0/月（免费层）
Claude Code: $10-20/月（精简使用）
总成本: $10-20/月 ✅ 最省钱
```

### 8.2.2 策略2：顺序流水线

**核心思想**: 任务分阶段，每阶段用最优工具

#### 示例：新功能开发流程

```mermaid
graph LR
    A[需求分析] -->|Claude Code| B[技术设计]
    B -->|Claude Code| C[代码生成]
    C -->|Gemini CLI| D[初稿实现]
    D -->|Claude Code| E[代码审查]
    E -->|Claude MCP| F[测试生成]
    F -->|Codex Cloud| G[CI/CD]
```

**详细步骤**:

```bash
# 阶段1：需求分析和设计（Claude Code - 推理能力强）
claude code "基于 PRD.md，生成技术设计文档"

# 阶段2：代码初稿（Gemini CLI - 免费 + 长上下文）
gemini "根据 design.md，实现完整功能"

# 阶段3：代码审查和精修（Claude Code - 质量高）
claude code "审查并优化 src/ 下的所有代码"

# 阶段4：测试生成（Claude Code + MCP）
claude code "使用 ai-testing-mcp 生成完整测试用例"

# 阶段5：云端执行测试（Codex）
codex delegate "运行所有测试并生成报告"
```

### 8.2.3 策略3：并行协同

**核心思想**: 多工具同时工作，加速开发

#### 示例：大型重构任务

```bash
# 使用 GNU parallel 或 tmux 并行执行

# 终端1：Claude Code 重构后端
claude code "重构 server/ 使用 Clean Architecture"

# 终端2：Gemini CLI 重构前端（长上下文优势）
gemini "重构 client/ 所有组件为 TypeScript"

# 终端3：Codex 在云端更新测试
codex delegate "更新所有单元测试以匹配新架构"
```

**时间节省**: 约 60%（三个任务从串行变并行）

---

## 8.3 工具链推荐

### 8.3.1 按项目规模推荐

#### 个人项目（1人）

**推荐**: Gemini CLI + Cursor

**理由**:
- ✅ 成本低（Gemini 免费 + Cursor $20/月）
- ✅ 配置简单
- ✅ Cursor 满足日常需求

**配置**:
```bash
# 安装工具
npm install -g @google/generative-ai-cli
code --install-extension cursor-ai

# 配置 Gemini
export GOOGLE_API_KEY="AIza..."

# 日常工作流
# - 日常编码：Cursor
# - 大型任务：Gemini CLI
```

#### 小团队（2-5人）

**推荐**: Claude Code + Cursor + Gemini CLI

**理由**:
- ✅ 能力互补
- ✅ 成本可控（$50-100/月/人）
- ✅ 支持团队协作

**配置**:
```bash
# 每人安装
npm install -g claude-code
npm install -g @google/generative-ai-cli

# 团队共享配置（Git 仓库）
project/
├── .claude/
│   ├── CLAUDE.md         # 项目上下文
│   └── config.json       # 团队配置
├── .gemini/
│   └── project.json
└── .cursor/
    └── settings.json
```

#### 中型团队（6-20人）

**推荐**: Claude Code + Codex + Cursor + BMad/Spec Kit

**理由**:
- ✅ 结构化流程（BMad/Spec Kit）
- ✅ 云端自动化（Codex）
- ✅ 强大定制能力（Claude Code MCP）

**配置**:
```bash
# 基础设施
├── .github/workflows/
│   ├── codex-delegate.yml    # Codex 云端任务
│   └── claude-review.yml     # Claude 自动审查
├── .claude/
│   ├── agents/              # Subagents（共享）
│   ├── skills/              # 团队 Skills
│   └── CLAUDE.md
├── bmad/                    # BMad 框架配置
│   └── workflows/
└── docs/
    └── constitution.md      # Spec Kit 治理文档
```

#### 大型企业（20+人）

**推荐**: Claude Code + Codex + BMad Enterprise + 自定义 MCP

**理由**:
- ✅ 完整自动化
- ✅ 可审计和合规
- ✅ 自定义集成

**配置**: 参考第9章（云端自动化）

---

## 8.4 配置最佳实践

### 8.4.1 统一的项目配置

#### CLAUDE.md（项目记忆）

**作用**: 所有 AI 工具共享的项目上下文

```markdown
# Project: E-Commerce Platform

## 项目概述
一个基于 Next.js + Express + PostgreSQL 的电商平台。

## 技术栈
- 前端: Next.js 14, React 18, TailwindCSS 3
- 后端: Express 4, TypeScript 5
- 数据库: PostgreSQL 15, Prisma ORM
- 测试: Jest 29, Playwright
- 部署: Vercel (前端), AWS ECS (后端)

## 架构原则
1. **Clean Architecture**: 严格分层（Domain → Application → Infrastructure）
2. **TDD**: 所有新功能必须先写测试
3. **Type Safety**: 100% TypeScript，严格模式

## 代码规范
- ESLint + Prettier
- 文件命名: kebab-case
- 组件命名: PascalCase
- 函数命名: camelCase

## 当前工作
- [x] 用户认证模块（JWT + Refresh Token）
- [ ] 商品管理（CRUD + 图片上传）
- [ ] 购物车（Redis 缓存）

## 重要文件
- `/docs/architecture.md` - 架构文档
- `/docs/api.md` - API 规范
- `/prisma/schema.prisma` - 数据模型

## AI 工具使用指南

### Claude Code
用于复杂任务、架构设计、代码审查

### Gemini CLI
用于日常编码、快速原型

### Codex
用于云端长时间任务（迁移、大规模重构）

## MCP Servers
- ai-testing: 自动化测试生成
- github: PR 管理
- linear: 任务同步
```

### 8.4.2 工具切换脚本

**自动选择最优工具**:

```bash
#!/bin/bash
# ai-task.sh - 智能任务分发

TASK="$1"
TASK_SIZE=$(echo "$TASK" | wc -w)

# 根据任务复杂度自动选择工具
if [ $TASK_SIZE -lt 10 ]; then
    # 简单任务 → Gemini（免费）
    echo "🤖 使用 Gemini CLI（简单任务）"
    gemini "$TASK"

elif [ $TASK_SIZE -lt 50 ]; then
    # 中等任务 → Claude Code
    echo "🧠 使用 Claude Code（中等复杂度）"
    claude code "$TASK"

else
    # 复杂任务 → Claude Code + Subagents
    echo "🚀 使用 Claude Code + Subagents（复杂任务）"
    claude code --subagent architect "$TASK"
fi
```

**使用**:
```bash
./ai-task.sh "添加一个按钮"              # → Gemini
./ai-task.sh "重构用户认证模块"           # → Claude Code
./ai-task.sh "设计整个微服务架构..."      # → Claude + Subagent
```

### 8.4.3 统一配置管理

**~/.aitools/config.yaml**:

```yaml
# 统一的 AI 工具配置

tools:
  claude:
    apiKey: ${ANTHROPIC_API_KEY}
    model: claude-sonnet-4-5
    maxTokens: 200000
    defaultSubagent: "developer"

  gemini:
    apiKey: ${GOOGLE_API_KEY}
    model: gemini-2.0-flash-exp
    maxTokens: 1000000
    enableSearch: true

  codex:
    apiKey: ${OPENAI_API_KEY}
    model: gpt-4o
    maxTokens: 128000
    cloudDelegation:
      enabled: true
      repository: myorg/myrepo

  cursor:
    model: claude-sonnet-4-5
    inlineCompletion: true

# 任务路由规则
routing:
  - pattern: "简单|快速|小"
    tool: gemini
  - pattern: "重构|架构|设计"
    tool: claude
  - pattern: "云端|长时间|后台"
    tool: codex
  - pattern: ".*"
    tool: claude  # 默认

# 团队共享配置
team:
  sharedAgents: ~/.aitools/agents/
  sharedSkills: ~/.aitools/skills/
  sharedCommands: ~/.aitools/commands/
```

---

## 8.5 团队协作配置

### 8.5.1 Git 集成配置

#### Pre-commit Hook（自动代码审查）

```bash
#!/bin/bash
# .git/hooks/pre-commit

echo "🔍 Running AI code review..."

# 获取暂存的文件
STAGED_FILES=$(git diff --cached --name-only --diff-filter=ACM | grep -E '\.(js|ts|jsx|tsx)$')

if [ -z "$STAGED_FILES" ]; then
    exit 0
fi

# 使用 Claude Code 审查（快速模式）
for FILE in $STAGED_FILES; do
    echo "Reviewing: $FILE"
    REVIEW=$(claude code --quick "审查这个文件的安全问题和明显错误" < "$FILE")

    if echo "$REVIEW" | grep -q "CRITICAL\|SECURITY"; then
        echo "❌ Critical issues found in $FILE"
        echo "$REVIEW"
        exit 1
    fi
done

echo "✅ Code review passed"
exit 0
```

#### Post-commit Hook（自动同步任务）

```bash
#!/bin/bash
# .git/hooks/post-commit

# 提取 commit message
COMMIT_MSG=$(git log -1 --pretty=%B)

# 如果提交关联了 Issue，自动更新 Linear
if echo "$COMMIT_MSG" | grep -qE "ISS-[0-9]+"; then
    ISSUE_ID=$(echo "$COMMIT_MSG" | grep -oE "ISS-[0-9]+" | head -1)

    # 使用 Claude Code + Linear MCP 更新任务
    claude code "更新 Linear 任务 $ISSUE_ID 状态为 In Progress"
fi
```

### 8.5.2 CI/CD 集成

#### GitHub Actions 工作流

```yaml
# .github/workflows/ai-review.yml
name: AI Code Review

on:
  pull_request:
    types: [opened, synchronize]

jobs:
  gemini-quick-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Quick Review (Gemini - Free)
        env:
          GOOGLE_API_KEY: ${{ secrets.GOOGLE_API_KEY }}
        run: |
          npm install -g @google/generative-ai-cli
          gemini "快速审查这个 PR 的代码" > review.txt

      - name: Comment on PR
        uses: actions/github-script@v6
        with:
          script: |
            const fs = require('fs');
            const review = fs.readFileSync('review.txt', 'utf8');
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: `## 🤖 Gemini Quick Review\n\n${review}`
            });

  claude-deep-review:
    runs-on: ubuntu-latest
    if: contains(github.event.pull_request.labels.*.name, 'critical')
    steps:
      - uses: actions/checkout@v3

      - name: Deep Review (Claude - Paid)
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          npm install -g claude-code
          claude code "深度审查这个 PR，重点检查安全、性能、可维护性" > deep-review.txt

      - name: Comment Deep Review
        uses: actions/github-script@v6
        with:
          script: |
            const fs = require('fs');
            const review = fs.readFileSync('deep-review.txt', 'utf8');
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: `## 🧠 Claude Deep Review\n\n${review}`
            });
```

**成本优化**:
- 所有 PR：Gemini 快速审查（免费）
- Critical PR：Claude 深度审查（按需付费）

### 8.5.3 团队协作协议

**团队约定文档**:

```markdown
# AI Tools 使用协议

## 工具选择指南

### 何时使用 Gemini CLI（免费）
- [x] 日常编码任务
- [x] 快速原型
- [x] 文档生成
- [x] 简单重构

### 何时使用 Claude Code（付费）
- [x] 复杂架构设计
- [x] 跨模块重构
- [x] 代码审查（Critical）
- [x] 测试生成（使用 MCP）

### 何时使用 Codex（付费）
- [x] 云端长时间任务（> 30分钟）
- [x] CI/CD 自动化
- [x] 大规模迁移

### 何时使用 Cursor（订阅）
- [x] IDE 内快速编码
- [x] 实时补全
- [x] 小范围重构

## 成本预算

**每人每月**: $50
- Cursor: $20（固定）
- Claude Code: $20（按需）
- Codex: $10（按需）
- Gemini: $0（免费）

## 代码审查流程

1. **自审**（提交前）
   ```bash
   gemini "审查我的代码"
   ```

2. **自动审查**（PR 创建时）
   - Gemini 快速审查（免费）
   - 所有 PR 都会触发

3. **深度审查**（Critical PR）
   - Claude Code 深度审查（付费）
   - 需要添加 `critical` 标签

4. **人工审查**（最终）
   - 必须至少 1 人 Approve

## CLAUDE.md 更新规范

- 每个新功能完成后更新 CLAUDE.md
- Commit 时使用 `[CLAUDE]` 前缀
- 示例：`[CLAUDE] 添加购物车功能描述`

## MCP Servers 使用

**已安装**:
- `ai-testing`: 测试生成
- `github`: PR 管理
- `linear`: 任务同步

**使用方法**:
```bash
# 生成测试
claude code "为 src/cart.ts 生成测试（使用 ai-testing-mcp）"

# 创建 PR
claude code "创建 PR: feat/shopping-cart（使用 github-mcp）"
```
```

---

## 8.6 实战案例

### 8.6.1 案例1：从零开发一个博客系统

**需求**: 7天内开发一个完整的博客系统（Next.js + PostgreSQL）

**工具协同方案**:

```mermaid
graph TD
    A[Day 1-2: 设计阶段] -->|Claude Code| B[架构设计]
    B -->|Claude Code| C[API 设计]

    C --> D[Day 3-5: 开发阶段]
    D -->|Gemini CLI| E[前端开发]
    D -->|Gemini CLI| F[后端开发]
    D -->|Claude Code MCP| G[测试生成]

    G --> H[Day 6: 审查阶段]
    H -->|Claude Code| I[代码审查]
    I -->|Claude Code| J[优化重构]

    J --> K[Day 7: 部署]
    K -->|Codex Cloud| L[CI/CD 配置]
    L -->|Codex Cloud| M[自动部署]
```

**详细步骤**:

```bash
# Day 1-2: 架构设计（Claude Code）
claude code "设计一个博客系统的完整架构，包括：
- Next.js 14 App Router
- PostgreSQL + Prisma
- JWT 认证
- Markdown 编辑器
- SEO 优化"

# Day 3-4: 前后端开发（Gemini CLI - 免费）
# 利用 Gemini 的长上下文，一次性生成大量代码
gemini "根据 architecture.md，实现完整的前端（Next.js）"
gemini "根据 architecture.md，实现完整的后端（Express）"

# Day 5: 测试生成（Claude Code + MCP）
claude code "使用 ai-testing-mcp 为所有 API 生成测试用例"
claude code "使用 ai-testing-mcp 生成 E2E 测试（Playwright）"

# Day 6: 代码审查和优化（Claude Code）
claude code "审查整个项目，优化代码质量和性能"

# Day 7: 部署（Codex Cloud）
codex delegate "配置 CI/CD，部署到 Vercel 和 AWS"
```

**成本**:
```
Gemini CLI: $0
Claude Code: $15（约 5小时高强度使用）
Codex: $5（云端部署任务）
总计: $20 ✅
```

**时间节省**: 传统开发需要 14 天，使用 AI 工具协同仅需 7 天。

### 8.6.2 案例2：大型遗留项目重构

**需求**: 重构一个 50,000 行的 React 项目（Class 组件 → Hooks）

**工具协同方案**:

```bash
# 阶段1：分析（Gemini CLI - 长上下文优势）
gemini "分析整个项目，生成重构计划（列出所有 Class 组件）"

# 阶段2：并行重构（使用多工具并行）
# 终端1：前端核心模块（Claude Code - 质量优先）
claude code "重构 src/components/core/ 所有 Class 组件为 Hooks"

# 终端2：业务模块（Gemini CLI - 免费）
gemini "重构 src/features/ 所有 Class 组件为 Hooks"

# 终端3：工具模块（Codex Cloud - 后台运行）
codex delegate "重构 src/utils/ 和 src/services/"

# 阶段3：测试验证（Claude Code + MCP）
claude code "为所有重构的组件生成测试"

# 阶段4：性能优化（Claude Code）
claude code "优化重构后的代码，使用 useMemo、useCallback"
```

**时间对比**:
```
单工具串行: 20天
多工具并行: 7天 ✅（节省 65%）
```

### 8.6.3 案例3：自动化代码审查流程

**需求**: 为团队建立自动化代码审查流程

**实现方案**:

```yaml
# .github/workflows/smart-review.yml
name: Smart Code Review

on:
  pull_request:
    types: [opened, synchronize]

jobs:
  # 第1层：快速筛查（Gemini - 免费）
  quick-scan:
    runs-on: ubuntu-latest
    outputs:
      has_issues: ${{ steps.scan.outputs.issues }}
    steps:
      - uses: actions/checkout@v3

      - name: Quick Scan
        id: scan
        env:
          GOOGLE_API_KEY: ${{ secrets.GOOGLE_API_KEY }}
        run: |
          gemini "快速扫描代码，检查明显错误（语法、导入、命名）" > scan.txt

          if grep -q "ERROR\|WARNING" scan.txt; then
            echo "issues=true" >> $GITHUB_OUTPUT
          fi

  # 第2层：中度审查（仅当快速扫描通过）
  medium-review:
    runs-on: ubuntu-latest
    needs: quick-scan
    if: needs.quick-scan.outputs.has_issues != 'true'
    steps:
      - name: Medium Review (Gemini)
        run: |
          gemini "审查代码质量（复杂度、重复、可读性）" > medium.txt

  # 第3层：深度审查（仅 Critical PR）
  deep-review:
    runs-on: ubuntu-latest
    if: contains(github.event.pull_request.labels.*.name, 'critical')
    steps:
      - name: Deep Review (Claude Code)
        env:
          ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
        run: |
          claude code "深度审查（安全、性能、架构、测试覆盖率）" > deep.txt
```

**成本优化**:
- 普通 PR（90%）: 仅 Gemini（免费）
- 问题 PR（5%）: Gemini 中度审查（免费）
- Critical PR（5%）: Claude 深度审查（$0.50/次）

**月成本**:
```
假设每月 200 个 PR:
- 180 个普通: $0
- 10 个问题: $0
- 10 个 Critical: $5

总计: $5/月 ✅（节省 90% vs 全部用 Claude）
```

---

## 8.7 总结

### 8.7.1 核心原则

1. **没有最好的工具，只有最合适的场景**
2. **成本优化**: 免费工具（Gemini）覆盖 70% 需求
3. **能力互补**: 付费工具（Claude/Codex）处理复杂任务
4. **并行协同**: 加速开发，节省时间

### 8.7.2 推荐工具组合

| 团队规模 | 核心组合 | 月成本 | 适用场景 |
|---------|---------|--------|----------|
| **个人** | Gemini + Cursor | $20 | 日常开发 + IDE 补全 |
| **小团队** | Gemini + Claude + Cursor | $50 | 质量和成本平衡 |
| **中型** | Claude + Codex + Cursor | $100 | 需要云端自动化 |
| **大型** | 全套 + BMad + 自定义MCP | $200+ | 企业级完整方案 |

### 8.7.3 实施路线图

#### 第1周：基础配置
```bash
# 安装所有工具
npm install -g claude-code @google/generative-ai-cli @openai/codex-cli

# 配置 API Keys
# 创建统一配置文件
```

#### 第2周：建立工作流
```bash
# 编写任务路由脚本
# 配置 Git Hooks
# 设置团队约定
```

#### 第3周：CI/CD 集成
```bash
# 配置 GitHub Actions
# 多层审查流程
# 成本监控
```

#### 第4周：优化和迭代
```bash
# 根据实际使用调整策略
# 优化成本分配
# 收集团队反馈
```

---

## 📚 扩展阅读

- [第2章：Claude Code 模块系统](02-claude-code-modules.md)
- [第6章：Codex 深度对比](06-codex.md)
- [第7章：Gemini CLI 工具分析](07-gemini-cli.md)
- [第9章：云端自动化](09-cloud-automation.md)

---

**下一章**: [第9章：云端自动化](09-cloud-automation.md) - 全天候 AI 编程实践

---

> **快速链接**: [返回目录](../README.md) | [第7章](07-gemini-cli.md) | [第9章](09-cloud-automation.md)
