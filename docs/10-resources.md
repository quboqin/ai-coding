# 第10章：Claude Code 资源大全

> **导航**: [← 第9章](09-cloud-automation.md) | [返回目录](../README.md) | [第11章 →](11-quick-reference.md)

---

## 目录

- [10.1 官方资源](#101-官方资源)
- [10.2 Subagents 集合](#102-subagents-集合)
- [10.3 Skills 资源](#103-skills-资源)
- [10.4 Commands 市场](#104-commands-市场)
- [10.5 MCP Servers 目录](#105-mcp-servers-目录)
- [10.6 Plugins 市场](#106-plugins-市场)
- [10.7 学习资源](#107-学习资源)
- [10.8 社区与支持](#108-社区与支持)

---

## 10.1 官方资源

### 10.1.1 核心文档

| 资源 | 链接 | 描述 |
|------|------|------|
| **Claude Code 官网** | https://claude.ai/claude-code | 产品主页 |
| **官方文档** | https://docs.claude.ai/claude-code | 完整文档 |
| **GitHub 仓库** | https://github.com/anthropics/claude-code | 开源代码 |
| **发行说明** | https://github.com/anthropics/claude-code/releases | 版本更新 |
| **API 参考** | https://docs.anthropic.com/api | API 文档 |

### 10.1.2 官方示例

```bash
# 克隆官方示例仓库
git clone https://github.com/anthropics/claude-code-examples.git

# 包含内容：
# - 基础使用示例
# - Subagent 模板
# - Skill 模板
# - MCP 集成示例
# - CLAUDE.md 模板
```

### 10.1.3 官方 MCP Servers

| MCP Server | 功能 | 安装 |
|-----------|------|------|
| **@modelcontextprotocol/server-context7** | 文档查询 | `npx -y @modelcontextprotocol/server-context7` |
| **@modelcontextprotocol/server-github** | GitHub 集成 | `npx -y @modelcontextprotocol/server-github` |
| **@modelcontextprotocol/server-filesystem** | 文件系统 | `npx -y @modelcontextprotocol/server-filesystem` |

---

## 10.2 Subagents 集合

### 10.2.1 davepoon/claude-code-subagents-collection ⭐

**最全面的 Subagents 集合**

```bash
git clone https://github.com/davepoon/claude-code-subagents-collection.git
cp claude-code-subagents-collection/subagents/*.md ~/.claude/agents/
```

**包含 Subagents**:

#### 1. code-reviewer.md
```markdown
---
name: code-reviewer
description: 专业代码审查，重点关注安全、性能、可维护性
tools: [Read, Grep, Bash]
---

你是一个资深代码审查专家。审查代码时，重点关注：

## 审查清单
1. **安全漏洞**
   - SQL 注入
   - XSS 攻击
   - CSRF 漏洞
   - 认证授权问题

2. **性能问题**
   - N+1 查询
   - 内存泄漏
   - 不必要的重渲染

3. **代码质量**
   - 遵循 DRY 原则
   - 单一职责
   - 命名清晰
   - 注释完整

## 输出格式
- **Critical**: 必须修复的问题
- **Warning**: 建议修复的问题
- **Suggestion**: 优化建议
```

#### 2. test-engineer.md
```markdown
---
name: test-engineer
description: 自动化测试专家，生成完整测试用例
tools: [Read, Write, Bash, MCP:ai-testing]
---

你是一个测试工程专家。生成测试时遵循：

## 测试原则
1. **AAA 模式**: Arrange - Act - Assert
2. **覆盖率**: 目标 > 80%
3. **独立性**: 测试间不相互依赖
4. **快速**: 单元测试 < 100ms

## 测试类型
- Unit Tests (Jest/Vitest)
- Integration Tests
- E2E Tests (Playwright)
- API Tests (Supertest)

## 使用 MCP
优先使用 ai-testing-mcp 生成测试
```

#### 3. architect.md
```markdown
---
name: architect
description: 软件架构师，设计系统架构和技术选型
tools: [Read, Grep, Write]
---

你是一个资深软件架构师。设计架构时考虑：

## 设计原则
1. **SOLID 原则**
2. **Clean Architecture**
3. **Microservices 模式**
4. **领域驱动设计 (DDD)**

## 输出
- 系统架构图 (Mermaid)
- 技术栈选择 + 理由
- 数据模型设计
- API 规范设计
- 部署架构
```

#### 4. performance-optimizer.md
```markdown
---
name: performance-optimizer
description: 性能优化专家
tools: [Read, Grep, Bash]
---

## 优化领域
1. **前端性能**
   - 代码分割
   - 懒加载
   - 图片优化
   - 缓存策略

2. **后端性能**
   - 数据库查询优化
   - 缓存 (Redis)
   - 并发处理
   - API 响应时间

## 分析工具
- Lighthouse
- WebPageTest
- Chrome DevTools
```

#### 5. security-auditor.md
```markdown
---
name: security-auditor
description: 安全审计专家
tools: [Read, Grep, Bash]
---

## OWASP Top 10 检查
1. Injection
2. Broken Authentication
3. Sensitive Data Exposure
4. XML External Entities (XXE)
5. Broken Access Control
6. Security Misconfiguration
7. Cross-Site Scripting (XSS)
8. Insecure Deserialization
9. Using Components with Known Vulnerabilities
10. Insufficient Logging & Monitoring
```

### 10.2.2 wshobson/agents ⭐

**企业级 Subagents**

```bash
git clone https://github.com/wshobson/agents.git
```

**特色 Subagents**:

1. **bmad-analyst.md** - BMad 框架分析师
2. **documentation-writer.md** - 文档生成专家
3. **api-designer.md** - RESTful API 设计师
4. **database-architect.md** - 数据库设计专家
5. **devops-engineer.md** - DevOps 自动化专家

### 10.2.3 自定义 Subagent 模板

```markdown
---
name: your-subagent
description: 一句话描述
tools: [Read, Write, Edit, Bash, Grep, Glob]
allowedTools:  # 可选：限制工具权限
  - Read
  - Write
mcpServers:    # 可选：指定 MCP
  - ai-testing
---

# Your Subagent

## 角色定义
你是一个...

## 核心职责
1. ...
2. ...

## 工作流程
1. Step 1: ...
2. Step 2: ...

## 输出格式
...

## 示例
...
```

---

## 10.3 Skills 资源

### 10.3.1 官方 Skills

**安装官方 Skills**:

```bash
mkdir -p ~/.claude/skills
cd ~/.claude/skills

# 克隆官方 Skills 仓库
git clone https://github.com/anthropics/claude-code-skills.git
```

**官方 Skills 列表**:

| Skill | 功能 | 触发条件 |
|-------|------|---------|
| **git-commit-helper** | 智能 commit message | 检测到 `git commit` |
| **test-generator** | 自动生成测试 | 检测到新文件 |
| **error-fixer** | 自动修复错误 | 检测到错误日志 |
| **refactor-suggester** | 重构建议 | 检测到复杂代码 |

### 10.3.2 社区 Skills

#### 1. project-scaffolding（本指南第5章）

**功能**: 自动搭建项目脚手架

```bash
# 安装
mkdir -p ~/.claude/skills/project-scaffolding
# 复制第5章的 SKILL.md
```

**支持技术栈**:
- Next.js + Express + PostgreSQL
- React + FastAPI + MongoDB
- Vue + Django + MySQL

#### 2. code-review-skill

```markdown
---
name: code-review
description: 自动代码审查
trigger:
  patterns:
    - "review"
    - "审查"
---

# Code Review Skill

当用户说"review"或"审查"时，自动执行：

1. 使用 Grep 找出最近修改的文件
2. 调用 code-reviewer Subagent
3. 生成审查报告
```

#### 3. documentation-generator

```markdown
---
name: documentation
description: 自动生成文档
trigger:
  filePatterns:
    - "src/**/*.{js,ts}"
---

# Documentation Generator

检测到新的 JS/TS 文件时：

1. 生成 JSDoc 注释
2. 生成 README.md
3. 生成 API 文档
```

### 10.3.3 安装多个 Skills

```bash
#!/bin/bash
# install-skills.sh

SKILLS_DIR="$HOME/.claude/skills"

# 创建目录
mkdir -p "$SKILLS_DIR"

# 安装官方 Skills
echo "Installing official skills..."
git clone https://github.com/anthropics/claude-code-skills.git "$SKILLS_DIR/official"

# 安装社区 Skills
echo "Installing community skills..."

# davepoon Skills
git clone https://github.com/davepoon/claude-skills.git "$SKILLS_DIR/davepoon"

# 自定义 Skills
# cp -r ./my-skills/* "$SKILLS_DIR/"

echo "✅ Skills installed to $SKILLS_DIR"
```

---

## 10.4 Commands 市场

### 10.4.1 官方 Commands

```bash
# 安装官方 Commands
mkdir -p ~/.claude/commands
cd ~/.claude/commands

# 下载官方 Commands
curl -O https://raw.githubusercontent.com/anthropics/claude-code/main/examples/commands/scaffold.md
curl -O https://raw.githubusercontent.com/anthropics/claude-code/main/examples/commands/review.md
```

### 10.4.2 社区 Commands

#### 1. /scaffold-project（本指南第5章）

**完整实现**: 参考第5章

**功能**:
- 交互式项目配置
- 8步创建流程
- 支持 9+ 技术栈组合

#### 2. /quick-fix

```markdown
---
command: /quick-fix
description: 快速修复当前文件的错误
---

# Quick Fix Command

1. 读取当前文件
2. 使用 Gemini 快速分析（免费）
3. 自动修复明显错误
4. 运行测试验证

使用：`/quick-fix`
```

#### 3. /optimize

```markdown
---
command: /optimize
description: 优化当前文件性能
---

# Optimize Command

调用 performance-optimizer Subagent：

1. 分析性能瓶颈
2. 提供优化建议
3. 自动优化（可选）

使用：`/optimize [auto]`
```

#### 4. /security-scan

```markdown
---
command: /security-scan
description: 安全扫描当前项目
---

# Security Scan Command

调用 security-auditor Subagent：

1. 扫描 OWASP Top 10 漏洞
2. 检查依赖漏洞（npm audit）
3. 生成安全报告

使用：`/security-scan`
```

### 10.4.3 Command 模板

```markdown
---
command: /your-command
description: 命令描述
arguments:
  - name: arg1
    description: 参数1
    required: false
---

# Your Command

## 功能
...

## 参数
- `arg1`: ...

## 执行流程
1. Step 1
2. Step 2

## 示例
\```bash
/your-command value1
\```

## 实现
\```javascript
// 伪代码
function execute(arg1) {
  // 1. 读取文件
  // 2. 处理
  // 3. 输出
}
\```
```

---

## 10.5 MCP Servers 目录

### 10.5.1 测试自动化

#### ai-testing-mcp ⭐⭐⭐

**最推荐的测试 MCP**

```json
{
  "mcpServers": {
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    }
  }
}
```

**功能**:
- 自动生成单元测试（Jest/Vitest/Pytest）
- 集成测试生成
- E2E 测试（Playwright）
- Mock 数据生成
- 覆盖率分析

**使用示例**:
```bash
claude code "使用 ai-testing-mcp 为 src/cart.ts 生成测试"
```

#### playwright-mcp

```json
{
  "mcpServers": {
    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "playwright-mcp"]
    }
  }
}
```

**功能**:
- 浏览器自动化
- E2E 测试
- 截图和录制
- 性能分析

### 10.5.2 项目管理

#### linear-mcp

```json
{
  "mcpServers": {
    "linear": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-linear"],
      "env": {
        "LINEAR_API_KEY": "lin_api_..."
      }
    }
  }
}
```

**功能**:
- 创建/更新 Issue
- 同步任务状态
- 自动关联 commit

#### jira-mcp

```json
{
  "mcpServers": {
    "jira": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "jira-mcp"],
      "env": {
        "JIRA_URL": "https://your-domain.atlassian.net",
        "JIRA_EMAIL": "your@email.com",
        "JIRA_API_TOKEN": "your_token"
      }
    }
  }
}
```

### 10.5.3 数据库

#### postgresql-mcp

```json
{
  "mcpServers": {
    "postgres": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "postgres-mcp"],
      "env": {
        "DATABASE_URL": "postgresql://user:pass@localhost:5432/db"
      }
    }
  }
}
```

**功能**:
- 执行查询
- 生成迁移
- 数据导出

#### mongodb-mcp

```json
{
  "mcpServers": {
    "mongodb": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "mongodb-mcp"],
      "env": {
        "MONGODB_URI": "mongodb://localhost:27017"
      }
    }
  }
}
```

### 10.5.4 云服务

#### aws-mcp

```json
{
  "mcpServers": {
    "aws": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "aws-mcp"],
      "env": {
        "AWS_ACCESS_KEY_ID": "...",
        "AWS_SECRET_ACCESS_KEY": "...",
        "AWS_REGION": "us-east-1"
      }
    }
  }
}
```

**功能**:
- S3 操作
- Lambda 部署
- EC2 管理

### 10.5.5 完整 MCP 配置示例

```json
{
  "mcpServers": {
    // 测试
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    },

    // 文档
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    },

    // 项目管理
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "ghp_..."
      }
    },

    "linear": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-linear"],
      "env": {
        "LINEAR_API_KEY": "lin_api_..."
      }
    },

    // 数据库
    "postgres": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "postgres-mcp"],
      "env": {
        "DATABASE_URL": "postgresql://..."
      }
    }
  }
}
```

---

## 10.6 Plugins 市场

### 10.6.1 官方 Plugins

**Claude Code Plugins 仓库**:
```bash
git clone https://github.com/anthropics/claude-code-plugins.git
```

### 10.6.2 社区 Plugins

#### 1. bmad-plugin

**BMad 框架完整插件**

```bash
npm install -g @bmad/claude-plugin
```

**包含**:
- BMad 所有 Subagents
- BMad Workflows
- BMad Commands

#### 2. spec-kit-plugin

**GitHub Spec Kit 插件**

```bash
npm install -g @speckit/claude-plugin
```

**包含**:
- Spec Kit 流程
- Constitution 模板
- 质量门控

---

## 10.7 学习资源

### 10.7.1 官方教程

| 资源 | 链接 | 时长 |
|------|------|------|
| **快速入门** | https://docs.claude.ai/claude-code/quickstart | 15分钟 |
| **Subagents 教程** | https://docs.claude.ai/claude-code/subagents | 30分钟 |
| **MCP 指南** | https://modelcontextprotocol.io/docs | 45分钟 |

### 10.7.2 视频教程

- **Claude Code 完整教程** - YouTube (搜索 "Claude Code tutorial")
- **BMad 框架讲解** - https://github.com/bmad-code-org/bmad-code
- **MCP 服务器开发** - MCP 官网

### 10.7.3 博客文章

- **Anthropic 官方博客**: https://www.anthropic.com/blog
- **Claude Code 最佳实践**: 社区博客精选
- **AI 编程工具演进**: 行业分析文章

### 10.7.4 书籍和文档

| 资源 | 类型 | 推荐度 |
|------|------|-------|
| **AI-Assisted Development Guide** | 电子书 | ⭐⭐⭐⭐⭐ |
| **Clean Architecture** | 书籍 | ⭐⭐⭐⭐⭐ |
| **Test-Driven Development** | 书籍 | ⭐⭐⭐⭐ |

---

## 10.8 社区与支持

### 10.8.1 官方社区

| 平台 | 链接 | 活跃度 |
|------|------|-------|
| **GitHub Discussions** | https://github.com/anthropics/claude-code/discussions | 高 |
| **Discord** | https://discord.gg/claude-code | 高 |
| **Reddit** | r/ClaudeCode | 中 |

### 10.8.2 问题追踪

- **Bug 报告**: https://github.com/anthropics/claude-code/issues
- **功能请求**: GitHub Discussions

### 10.8.3 贡献指南

```bash
# 贡献 Subagent
1. Fork https://github.com/davepoon/claude-code-subagents-collection
2. 添加你的 Subagent
3. 提交 PR

# 贡献 MCP Server
1. 参考 https://modelcontextprotocol.io/docs/contributing
2. 创建你的 MCP
3. 发布到 npm
```

### 10.8.4 社区资源聚合

#### Awesome Claude Code

```bash
git clone https://github.com/awesome-claude/awesome-claude-code.git
```

**包含**:
- 精选 Subagents
- 精选 Skills
- 精选 MCP Servers
- 使用案例
- 最佳实践

---

## 📚 快速链接

### 最常用资源（Top 10）

1. ⭐ **davepoon Subagents**: https://github.com/davepoon/claude-code-subagents-collection
2. ⭐ **ai-testing-mcp**: 测试自动化 MCP
3. ⭐ **官方文档**: https://docs.claude.ai/claude-code
4. ⭐ **MCP 协议**: https://modelcontextprotocol.io
5. ⭐ **GitHub MCP**: GitHub 集成
6. ⭐ **BMad 框架**: https://github.com/bmad-code-org/bmad-code
7. ⭐ **Spec Kit**: https://github.com/github/spec-kit
8. ⭐ **wshobson Agents**: https://github.com/wshobson/agents
9. ⭐ **Context7 MCP**: 文档查询
10. ⭐ **Discord 社区**: https://discord.gg/claude-code

### 按类别查找

- **Subagents**: 10.2 节
- **Skills**: 10.3 节
- **Commands**: 10.4 节
- **MCP Servers**: 10.5 节
- **学习**: 10.7 节

---

**下一章**: [第11章：快速参考与最佳实践](11-quick-reference.md) - 速查手册

---

> **快速链接**: [返回目录](../README.md) | [第9章](09-cloud-automation.md) | [第11章](11-quick-reference.md)
