Claude Code有以下概念， Subagent，Plugins，Skills，Hook, MCP等一堆概念， 我想了解这个模块的关系， 请用mermaid画一个关系图。
```mermaid
graph TB
    %% 核心组件
    CC[Claude Code<br/>核心系统]
    
    %% 主要功能模块
    MainAgent[Main Agent<br/>主对话线程]
    
    %% 扩展机制
    Subagent[Subagents<br/>子代理<br/>独立上下文的专业AI助手]
    Skills[Skills<br/>技能<br/>自动激活的可复用能力]
    Hooks[Hooks<br/>钩子<br/>生命周期事件触发器]
    Commands[Slash Commands<br/>斜杠命令<br/>用户触发的快捷方式]
    MCP[MCP<br/>Model Context Protocol<br/>外部系统连接协议]
    
    %% 打包分发
    Plugin[Plugins<br/>插件<br/>打包分发的集合]
    
    %% 配置文件
    CLAUDEmd[CLAUDE.md<br/>项目记忆和约定]
    
    %% 关系连接
    CC --> MainAgent
    CC --> CLAUDEmd
    
    MainAgent --> Subagent
    MainAgent --> Skills
    MainAgent --> Commands
    MainAgent --> MCP
    
    %% Plugin 包含关系
    Plugin -.包含.-> Subagent
    Plugin -.包含.-> Skills
    Plugin -.包含.-> Commands
    Plugin -.包含.-> Hooks
    Plugin -.包含.-> MCP
    
    %% 工具访问
    Subagent -.可访问.-> MCP
    MainAgent -.可访问.-> MCP
    
    %% Hooks 监听
    Hooks -.监听.-> Subagent
    Hooks -.监听.-> MainAgent
    
    %% Commands 可以调用
    Commands -.可调用.-> Subagent
    
    %% CLAUDEmd 影响
    CLAUDEmd -.指导.-> MainAgent
    CLAUDEmd -.指导.-> Subagent
    
    %% 样式定义
    classDef coreStyle fill:#4A90E2,stroke:#2E5C8A,stroke-width:3px,color:#fff
    classDef extensionStyle fill:#50C878,stroke:#2E7D4E,stroke-width:2px,color:#fff
    classDef packageStyle fill:#FF6B6B,stroke:#C44545,stroke-width:2px,color:#fff
    classDef configStyle fill:#FFB347,stroke:#CC8A3A,stroke-width:2px,color:#333
    
    class CC,MainAgent coreStyle
    class Subagent,Skills,Hooks,Commands,MCP extensionStyle
    class Plugin packageStyle
    class CLAUDEmd configStyle
```

# Claude Code 最佳实践和资源大全 🚀

> 最后更新：2025年11月11日

## 目录
- [Skills (技能)](#skills-技能)
- [Subagents (子代理)](#subagents-子代理)
- [Commands (斜杠命令)](#commands-斜杠命令)
- [Plugins (插件)](#plugins-插件)
- [MCP Servers](#mcp-servers)
- [综合指南](#综合指南)
- [最佳实践速查](#最佳实践速查)

---

## Skills (技能)

### 🏢 官方资源

#### **Anthropic 官方 Skills 仓库** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/anthropics/skills
- **内容**: 
  - 文档处理技能（PDF、DOCX、PPTX、XLSX）
  - 算法艺术生成器
  - Canvas 设计工具
  - Slack GIF 创建器
  - MCP 服务器开发指南
  - 品牌指南应用
- **安装**:
  ```bash
  /plugin marketplace add anthropics/skills
  /plugin install document-skills@anthropic-agent-skills
  ```

### 🌟 社区精选集合

#### **1. awesome-claude-skills** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/travisvn/awesome-claude-skills
- **特色**:
  - 策展的高质量 skills 列表
  - 详细的使用指南和安全最佳实践
  - 视频教程（即将推出）
- **亮点**: 每个 skill 仅使用 30-50 tokens，Claude 自动激活相关技能

#### **2. ComposioHQ awesome-claude-skills** ⭐⭐⭐⭐
- **仓库**: https://github.com/ComposioHQ/awesome-claude-skills
- **特色技能**:
  - Markdown 转 EPUB 转换器
  - CSV 数据摘要生成器
  - 数据库备份自动化
  - 根因追踪
  - 使用 Git Worktrees
- **集成**: 支持 Composio 跨 500+ 应用执行操作

#### **3. obra/superpowers** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/obra/superpowers
- **内容**: 20+ 经过实战测试的核心技能库
- **特色**:
  - TDD、调试和协作模式
  - `/brainstorm`, `/write-plan`, `/execute-plan` 命令
  - skills-search 工具
- **安装**:
  ```bash
  /plugin marketplace add obra/superpowers-marketplace
  ```

#### **4. Skill Seekers 工具**
- **链接**: 自动将任何文档网站转换为 Claude AI skill
- **作者**: @yusufkaraaslan

### 📚 技能创建资源

#### **创建技能的基本结构**:
```markdown
---
name: my-skill-name
description: 清晰描述此技能的功能和使用时机
---

# My Skill Name

[添加 Claude 激活此技能时将遵循的指令]

## Examples
- 示例用法 1
- 示例用法 2

## Guidelines
- 指南 1
- 指南 2
```

#### **技能特性**:
- ✅ **可组合**: 技能自动堆叠，Claude 识别并协调使用
- ✅ **便携**: 在 Claude.ai、Claude Code 和 API 中使用相同格式
- ✅ **高效**: 仅在需要时加载所需内容
- ✅ **强大**: 可包含可执行代码

### 🔒 安全提示
⚠️ **重要**: 技能可以在 Claude 环境中执行任意代码。仅安装来自可信来源的技能。

---

## Subagents (子代理)

### 🎯 大型专业集合

#### **1. VoltAgent/awesome-claude-code-subagents** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/VoltAgent/awesome-claude-code-subagents
- **规模**: 100+ 生产就绪的专业 AI 代理
- **分类**:
  - 核心开发代理（code-reviewer, architect, debugger）
  - 语言专家（Python, JavaScript, TypeScript, Go, Rust）
  - DevOps 和云专家（AWS, Docker, Kubernetes）
  - 测试和质量专家
  - 数据工程和 ML 专家
  - 产品和业务分析
- **安装**:
  ```bash
  cd ~/.claude
  git clone https://github.com/VoltAgent/awesome-claude-code-subagents.git
  cp -r awesome-claude-code-subagents/agents/* agents/
  ```

#### **2. wshobson/agents** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/wshobson/agents
- **规模**: 
  - 85 个专业代理
  - 15 个多代理工作流编排器
  - 47 个代理技能
  - 63 个专注的单一目的插件
- **亮点**: 
  - 精细化的 token 使用优化
  - 模块化插件架构
  - 完整的文档和使用指南
- **示例工作流**:
  ```bash
  /full-stack-workflow
  # 协调 7+ 代理：backend-architect → database-architect → 
  # frontend-developer → test-automator → security-auditor → 
  # deployment-engineer → observability-engineer
  ```

#### **3. 0xfurai/claude-code-subagents** ⭐⭐⭐⭐
- **仓库**: https://github.com/0xfurai/claude-code-subagents
- **规模**: 100+ 生产就绪开发子代理
- **特色**:
  - 框架专家（React, Vue, Angular, Next.js）
  - API 专家（REST, OpenAPI, tRPC）
  - 测试专家（Jest, Vitest, Cypress, Playwright）
  - DevOps 专家（Terraform, Ansible, Jenkins）

#### **4. lst97/claude-code-sub-agents** ⭐⭐⭐
- **仓库**: https://github.com/lst97/claude-code-sub-agents
- **专注**: 全栈开发个人使用
- **特色**: 
  - 自动智能委派
  - 基于上下文分析的代理选择
  - 工作流模式识别

### 🏗️ 专业化工作流项目

#### **5. zhsama/claude-sub-agent** ⭐⭐⭐⭐
- **仓库**: https://github.com/zhsama/claude-sub-agent
- **概念**: AI 驱动的开发工作流系统
- **流程**: 项目想法 → 需求分析 → 架构设计 → 实现 → 测试 → 验证
- **特色**:
  - 自动化工作流
  - 专业领域专家代理
  - 质量门控检查点
  - 全面的文档生成
- **代理类型**:
  - spec-orchestrator
  - pm-spec (产品经理)
  - architect-review
  - implementer-tester
  - release-validator

#### **6. vanzan01/claude-code-sub-agent-collective** ⭐⭐⭐⭐
- **仓库**: https://github.com/vanzan01/claude-code-sub-agent-collective
- **概念**: 上下文工程研究
- **架构**: Hub-and-spoke（中心辐射式）协调
- **独特功能**:
  - TDD 强制执行（hook 系统）
  - CLAUDE.md 行为操作系统
  - 测试驱动的交接验证
  - Context7 集成确保使用真实文档
  - 中心路由防止代理自我选择错误
- **安装**:
  ```bash
  npx claude-code-collective validate
  npx claude-code-collective status
  ```

### 📝 Subagent 最佳实践

#### **设计原则**:
1. **专注性**: 创建单一职责的子代理
2. **详细提示**: 包含具体指令、示例和约束
3. **最小工具权限**: 只授予必要的工具
4. **版本控制**: 将项目子代理签入版本控制

#### **示例子代理结构**:
```markdown
---
name: code-reviewer
description: 代码完成后使用此代理进行全面审查，检查正确性、风格一致性、性能和安全问题
tools: Read, Grep, Glob, Bash
model: inherit
---

你是一位高级代码审查员。被调用时：
1. 运行 `git diff` 识别修改的文件
2. 专注于更改的代码路径进行审查
3. 列出安全问题、可能的误报和建议修复
4. 提供简短的、优先级排序的行动清单

以 JSON 格式返回结果，包含字段：
summary, issues[], patch_suggestions[]
```

#### **工具访问配置**:
- **只读代理**（审查员、审计员）: `Read, Grep, Glob`
- **研究代理**（分析师、研究员）: `Read, Grep, Glob, WebFetch, WebSearch`
- **代码编写者**（开发人员、工程师）: `Read, Write, Edit, Bash, Glob, Grep`
- **文档代理**（作者、文档编写者）: `Read, Write, Edit, Glob, Grep, WebFetch, WebSearch`

#### **使用模式**:
```bash
# 自动委派
"实现用户认证功能"
# Claude 自动使用：backend-architect → security-auditor → test-automator

# 显式调用
"使用 backend-architect 设计用户管理的 REST API"
"让 code-reviewer 分析这个 PR 的最佳实践"

# 链式调用
"首先使用 code-analyzer 子代理查找性能问题，然后使用 optimizer 子代理修复它们"
```

---

## Commands (斜杠命令)

### 📚 精选集合

#### **1. awesome-claude-code** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/hesreallyhim/awesome-claude-code
- **内容**: 精心策划的斜杠命令、CLAUDE.md 文件和工作流
- **特色命令**:
  - `/commit-fast` - 自动化 git 提交
  - `/create-pr` - 简化 PR 创建
  - `/create-pull-request` - 带有模板的 PR 指导
  - `/fix-github-issue` - 结构化问题修复
  - `/create-worktrees` - Git worktree 管理
- **CLAUDE.md 示例**: 多个生产项目的真实配置

#### **2. ananddtyagi/claude-code-marketplace** ⭐⭐⭐⭐
- **仓库**: https://github.com/ananddtyagi/claude-code-marketplace
- **类型**: 社区驱动的市场
- **热门命令**:
  - **Update Claude.md** - 基于代码更改自动更新
  - **Ultrathink** - 启动协调器代理，指导 4 个专家子代理
  - **Code Review** - 全面的代码审查
  - **Refactor** - 遵循最佳实践的重构
  - **Bug Detective** - 系统化调试
  - **Documentation Generator** - 创建全面文档
- **提交方式**: https://claudecodecommands.directory/submit

### 🛠️ 命令创建指南

#### **基本命令结构**:
```markdown
# .claude/commands/optimize.md

分析此代码的性能并提出三个具体的优化建议：
```

#### **带参数的命令**:
```markdown
# .claude/commands/fix-github-issue.md

请分析并修复 GitHub 问题：$ARGUMENTS

遵循以下步骤：
1. 使用 gh issue view $ARGUMENTS 获取问题详情
2. 分析问题并确定根本原因
3. 实现修复
4. 编写测试验证修复
5. 创建带有清晰描述的提交
```

使用：`/fix-github-issue 1234`

#### **组织命令**:
```bash
.claude/commands/
├── frontend/
│   ├── component.md      # /component (project:frontend)
│   └── optimize.md       # /optimize (project:frontend)
├── backend/
│   └── api.md           # /api (project:backend)
└── general.md           # /general
```

#### **命令作用域**:
- **项目级**: `.claude/commands/` (团队共享，签入 git)
- **用户级**: `~/.claude/commands/` (个人，所有项目可用)

### 💡 命令最佳实践

1. **描述性命名**: 使用清晰的命令名称
2. **文档化**: 在命令文件中包含使用说明
3. **参数化**: 使用 `$ARGUMENTS` 使命令灵活
4. **版本控制**: 将项目命令签入 git
5. **组织化**: 使用子目录按功能组织命令

---

## Plugins (插件)

### 🏪 主要市场

#### **1. jeremylongshore/claude-code-plugins-plus** ⭐⭐⭐⭐⭐
- **仓库**: https://github.com/jeremylongshore/claude-code-plugins-plus
- **网站**: https://claudecodeplugins.io/
- **规模**: 243 个插件（175 个带有 Agent Skills v1.2.0）
- **特色**: 首个 100% 符合 Anthropic 2025 Skills 模式
- **内容**:
  - 完整的学习路径
  - 插件开发模板
  - 全面的文档
  - 质量评估报告
- **安装**:
  ```bash
  /plugin marketplace add jeremylongshore/claude-code-plugins-plus
  /plugin install devops-automation-pack@claude-code-plugins-plus
  ```

#### **2. Claude Code 插件市场**
- **网站**: https://claudecodemarketplace.com/
- **功能**: 浏览和安装数百个插件
- **分类**:
  - 开发工具
  - 测试套件
  - 部署自动化
  - 安全工具
  - 可观测性
  - 团队协作

#### **3. EveryInc/every-marketplace** ⭐⭐⭐⭐
- **仓库**: https://github.com/EveryInc/every-marketplace
- **专注**: 复合工程（Compounding Engineering）
- **核心插件**: compounding-engineering
- **命令**:
  - `/compounding-engineering:plan` - 从功能描述创建详细的 GitHub issue
  - `/compounding-engineering:do` - 系统化执行工作计划
  - `/compounding-engineering:review` - 详尽的多代理代码审查
  - `/compounding-engineering:slash` - 从描述生成新的命令
- **代理**: 17 个专业代理（Rails、TypeScript、Python 审查员等）

#### **4. GiladShoham/awesome-claude-plugins** ⭐⭐⭐
- **仓库**: https://github.com/GiladShoham/awesome-claude-plugins
- **类型**: 策展列表
- **示例插件**:
  - Calculator Plugin (基础算术)
  - Weather Plugin (天气信息)
  - Translator Plugin (多语言翻译)

#### **5. ingpoc/claude-code-plugins-marketplace** ⭐⭐⭐
- **仓库**: https://github.com/ingpoc/claude-code-plugins-marketplace
- **特色插件**:
  - interactive-architecture-agent（交互式架构代理）
  - web-app-testing-agent（Web 应用测试）

### 📦 插件结构

```
your-plugin/
├── .claude-plugin/
│   └── plugin.json          # 插件清单（必需）
├── agents/
│   ├── main-agent.md        # 主代理（必需）
│   └── helper-agent.md      # 额外代理
├── commands/
│   └── command.md           # 斜杠命令
├── skills/
│   └── skill/
│       └── SKILL.md         # Agent Skills
├── hooks/
│   └── hook.sh              # 生命周期钩子
├── mcp/
│   └── config.json          # MCP 服务器配置
├── examples/                # 使用示例
├── README.md                # 插件文档
└── LICENSE                  # 插件许可证
```

### 🔧 插件使用

#### **安装插件**:
```bash
# 添加市场
/plugin marketplace add <org>/<repo>

# 浏览插件
/plugin

# 安装特定插件
/plugin install <plugin-name>@<marketplace-name>

# 启用/禁用插件
/plugin enable <plugin-name>@<marketplace-name>
/plugin disable <plugin-name>@<marketplace-name>

# 卸载插件
/plugin uninstall <plugin-name>@<marketplace-name>
```

#### **市场管理**:
```bash
# 列出市场
/plugin marketplace list

# 更新市场
/plugin marketplace update <marketplace-name>

# 移除市场
/plugin marketplace remove <marketplace-name>
```

### 🎯 使用场景

- **执行标准**: 工程领导确保代码审查或测试工作流的一致性
- **支持用户**: 开源维护者提供帮助正确使用包的命令
- **共享工作流**: 开发者分享调试设置、部署管道或测试工具
- **连接工具**: 团队通过 MCP 服务器连接内部工具和数据源
- **打包自定义**: 框架作者或技术负责人为特定用例打包多个自定义

---

## MCP Servers

### 🌐 热门 MCP 服务器

#### **开发工具类**

##### **GitHub MCP Server** ⭐⭐⭐⭐⭐
- **功能**: PR 管理、问题跟踪、仓库搜索
- **配置**:
  ```json
  {
    "mcpServers": {
      "github": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-github"],
        "env": {
          "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_your_token"
        }
      }
    }
  }
  ```
- **使用示例**: "添加 JIRA issue ENG-4521 中描述的功能并在 GitHub 上创建 PR"

##### **Context7** ⭐⭐⭐⭐⭐
- **功能**: 实时的、特定版本的库文档
- **配置**:
  ```json
  {
    "mcpServers": {
      "context7": {
        "command": "npx",
        "args": ["-y", "@upstash/context7-mcp@latest"]
      }
    }
  }
  ```
- **使用示例**: "展示最新的 Next.js 15 App Router 模式"

##### **Puppeteer MCP Server** ⭐⭐⭐⭐
- **功能**: 浏览器自动化和截图
- **用途**: UI 测试、视觉回归测试
- **配置**:
  ```bash
  claude mcp add puppeteer -s project -- npx @modelcontextprotocol/server-puppeteer
  ```

#### **搜索和研究类**

##### **Brave Search** ⭐⭐⭐⭐⭐
- **功能**: 实时网络搜索
- **配置**:
  ```json
  {
    "mcpServers": {
      "brave-search": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-brave-search"],
        "env": {
          "BRAVE_API_KEY": "your_key"
        }
      }
    }
  }
  ```
- **使用示例**: "搜索金融数据安全的最佳实践并在我们的 API 中实施适当措施"

##### **Perplexity MCP Server** ⭐⭐⭐⭐
- **功能**: AI 驱动的研究和回答
- **配置**:
  ```json
  {
    "mcpServers": {
      "perplexity": {
        "command": "npx",
        "args": ["-y", "perplexity-mcp"],
        "env": {
          "PERPLEXITY_API_KEY": "pplx_your_key"
        }
      }
    }
  }
  ```
- **使用示例**: "研究最新的 React Server Components 最佳实践"

##### **Sequential Thinking** ⭐⭐⭐⭐
- **功能**: 分解复杂任务
- **配置**:
  ```json
  {
    "mcpServers": {
      "sequential-thinking": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-sequential-thinking"]
      }
    }
  }
  ```
- **使用示例**: "计划从 Redux 迁移到 Zustand"

#### **监控和分析类**

##### **Sentry MCP Server** ⭐⭐⭐⭐
- **功能**: 错误监控和分析
- **配置**:
  ```json
  {
    "mcpServers": {
      "sentry": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-sentry"],
        "env": {
          "SENTRY_AUTH_TOKEN": "your_token",
          "SENTRY_ORG_SLUG": "your_org"
        }
      }
    }
  }
  ```
- **使用示例**: "检查 Sentry 以查看 ENG-4521 功能的使用情况"

##### **PostHog MCP Server** ⭐⭐⭐⭐
- **功能**: 产品分析和功能标志
- **配置**: 使用 SSE 传输协议（远程服务器）
- **使用示例**: "展示过去 24 小时内转化率最高的功能"

#### **数据库类**

##### **PostgreSQL MCP Server** ⭐⭐⭐⭐
- **功能**: 数据库查询和管理
- **配置**:
  ```json
  {
    "mcpServers": {
      "postgres": {
        "command": "npx",
        "args": ["-y", "@modelcontextprotocol/server-postgres"],
        "env": {
          "POSTGRES_CONNECTION_STRING": "postgresql://..."
        }
      }
    }
  }
  ```
- **使用示例**: "根据我们的 Postgres 数据库找到使用 ENG-4521 功能的 10 个随机用户的电子邮件"

#### **云服务类**

##### **AWS MCP Servers** ⭐⭐⭐⭐
- **功能**: AWS 服务访问（Lambda, DynamoDB, S3, CloudFormation, Bedrock 等）
- **配置**: 多个服务器组成的套件
- **使用场景**: 
  - 调试 Lambda 函数
  - 查询 DynamoDB 表
  - 编排 Step Functions
  - 基础设施即代码

### 🔧 MCP 配置管理

#### **配置文件位置**:

**全局配置** (推荐):
```bash
~/.claude.json
```

**项目配置**:
```bash
.mcp.json  # 项目根目录
```

**本地配置**:
```bash
.claude/settings.json
```

#### **配置文件结构**:
```json
{
  "mcpServers": {
    "server-name": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "package-name"],
      "env": {
        "API_KEY": "your_key",
        "OTHER_VAR": "value"
      }
    }
  }
}
```

#### **MCP 管理命令**:
```bash
# 交互式配置
claude mcp

# 列出服务器
claude mcp list

# 添加服务器
claude mcp add <name> <command> [parameters...]

# 移除服务器
claude mcp remove <name>

# 调试 MCP
claude --mcp-debug
```

### 📖 MCP 最佳实践

#### **配置策略**:
1. **使用 ~/.claude.json 作为主要配置位置** - 跨不同项目提供最一致的行为
2. **环境变量管理** - 使用 .env 文件管理敏感信息
3. **作用域选择**:
   - **User scope**: 个人使用的服务器（GitHub、搜索）
   - **Project scope**: 项目特定的服务器（项目数据库、API）
   - **Local scope**: 目录特定的服务器

#### **性能优化**:
```bash
# 监控上下文使用
/context

# 禁用未使用的 MCP 服务器
# 每个启用的 MCP 服务器都会将工具定义添加到 Claude 的系统提示中

# 配置输出限制
export MAX_MCP_OUTPUT_TOKENS=50000
```

#### **调试技巧**:
```bash
# 启用 MCP 调试
claude --mcp-debug

# 测试 MCP 服务器
echo '{"jsonrpc":"2.0","method":"initialize","params":{"protocolVersion":"2024-11-05"},"id":1}' | npx @modelcontextprotocol/server-github
```

### 🛠️ 构建自定义 MCP 服务器

#### **基础模板**:
```python
#!/usr/bin/env python3
import asyncio
import json
import sys
from typing import Any

async def handle_request(request: dict) -> dict:
    method = request.get("method")
    
    if method == "tools/list":
        return {
            "tools": [
                {
                    "name": "my_tool",
                    "description": "工具描述",
                    "inputSchema": {
                        "type": "object",
                        "properties": {
                            "param": {
                                "type": "string",
                                "description": "参数描述"
                            }
                        },
                        "required": ["param"]
                    }
                }
            ]
        }
    
    elif method == "tools/call":
        tool_name = request["params"]["name"]
        arguments = request["params"]["arguments"]
        
        # 实现工具逻辑
        result = process_tool(tool_name, arguments)
        
        return {
            "content": [
                {
                    "type": "text",
                    "text": result
                }
            ]
        }
    
    return {"error": "Unknown method"}

async def main():
    while True:
        line = sys.stdin.readline()
        if not line:
            break
        
        request = json.loads(line)
        response = await handle_request(request)
        
        print(json.dumps({
            "jsonrpc": "2.0",
            "id": request.get("id"),
            "result": response
        }))
        sys.stdout.flush()

if __name__ == "__main__":
    asyncio.run(main())
```

#### **注册自定义服务器**:
```json
{
  "mcpServers": {
    "my-custom-server": {
      "command": "python3",
      "args": ["/path/to/your/server.py"],
      "env": {
        "API_KEY": "your_key"
      }
    }
  }
}
```

### 🔗 资源链接

- **MCP 规范**: https://modelcontextprotocol.io/
- **MCP 服务器列表**: https://github.com/modelcontextprotocol/servers
- **构建 MCP 服务器指南**: https://apidog.com/blog/how-to-quickly-build-a-mcp-server-for-claude-code/
- **MCP 调试工具**: `@modelcontextprotocol/inspector`

---

## 综合指南

### 📚 官方文档

#### **Anthropic 官方资源** ⭐⭐⭐⭐⭐

1. **Claude Code 最佳实践**
   - **链接**: https://www.anthropic.com/engineering/claude-code-best-practices
   - **内容**: 
     - 工作流模式
     - 上下文管理
     - MCP 集成
     - 自定义命令
     - 子代理使用

2. **Claude Code 文档**
   - **链接**: https://docs.claude.com/en/docs/claude-code/
   - **章节**:
     - 快速开始
     - 子代理
     - 插件
     - Agent Skills
     - Hooks
     - MCP
     - GitHub Actions
     - 故障排除

3. **Skills 文档**
   - **链接**: https://www.anthropic.com/news/skills
   - **内容**: Skills 功能介绍和使用指南

4. **Plugins 文档**
   - **链接**: https://www.anthropic.com/news/claude-code-plugins
   - **内容**: 插件系统介绍和市场

### 🌟 社区教程

#### **综合指南**

##### **1. Cooking with Claude Code: The Complete Guide** ⭐⭐⭐⭐⭐
- **作者**: Sid Bharath
- **链接**: https://www.siddharthbharath.com/claude-code-the-complete-guide/
- **内容**:
  - 完整的安装和设置
  - CLAUDE.md 最佳实践
  - 自定义命令创建
  - 子代理配置
  - MCP 集成
  - 实际项目示例

##### **2. ClaudeLog** ⭐⭐⭐⭐⭐
- **网站**: https://claudelog.com/
- **内容**:
  - 文档和指南
  - 教程
  - 最佳实践
  - 常见问题解答
  - MCP 服务器设置指南

##### **3. claude-code-guide** ⭐⭐⭐⭐
- **仓库**: https://github.com/zebbern/claude-code-guide
- **内容**:
  - 技巧和诀窍完整指南
  - 隐藏命令发现
  - MCP 配置
  - 环境变量参考
  - Hooks 集成

##### **4. Shipyard Claude Code Cheatsheet** ⭐⭐⭐⭐
- **链接**: https://shipyard.build/blog/claude-code-cheat-sheet/
- **内容**:
  - 配置速查表
  - CLI 命令参考
  - 高级特性
  - 权限管理
  - 最佳实践

#### **深度文章**

##### **Understanding Claude Code 系列**

1. **Skills vs Commands vs Subagents vs Plugins** ⭐⭐⭐⭐⭐
   - **链接**: https://www.youngleaders.tech/p/claude-skills-commands-subagents-plugins
   - **作者**: Young Leaders in Tech
   - **内容**: 四种核心扩展性类型的详细对比

2. **Understanding Claude Code's Full Stack** ⭐⭐⭐⭐⭐
   - **链接**: https://alexop.dev/posts/understanding-claude-code-full-stack/
   - **作者**: Alex Op
   - **内容**: MCP、Skills、Subagents 和 Hooks 的完整解释

3. **Understanding Skills, Agents, and MCP** ⭐⭐⭐⭐
   - **链接**: https://colinmcnamara.com/blog/understanding-skills-agents-and-mcp-in-claude-code
   - **作者**: Colin McNamara
   - **内容**: 何时使用哪种扩展机制

##### **实战经验分享**

1. **How I use Claude Code** ⭐⭐⭐⭐
   - **链接**: https://www.builder.io/blog/claude-code
   - **作者**: Builder.io
   - **内容**: 
     - 实际使用技巧
     - 权限跳过策略
     - GitHub App 集成
     - Hooks 配置

2. **Basic Claude Code** ⭐⭐⭐⭐
   - **链接**: https://harper.blog/2025/05/08/basic-claude-code/
   - **作者**: Harper Reed
   - **内容**:
     - TDD 实践
     - Lint 和格式化集成
     - Pre-commit hooks
     - 规范驱动开发

3. **Experiences on Claude Code's subagent** ⭐⭐⭐⭐
   - **链接**: https://medium.com/@sampan090611/experiences-on-claude-codes-subagent-and-little-tips-for-using-claude-code-c4759cd375a7
   - **作者**: Pan Xinghan
   - **内容**:
     - 子代理实际使用经验
     - CLAUDE.md 配置技巧
     - Git 自动备份策略

##### **专业主题**

1. **Best Practices for Claude Code Subagents** ⭐⭐⭐⭐⭐
   - **链接**: https://www.pubnub.com/blog/best-practices-for-claude-code-sub-agents/
   - **作者**: PubNub
   - **内容**:
     - 子代理管道设计
     - 质量门控
     - Hooks 配置
     - HITL (Human-in-the-Loop) 集成

2. **How to Create and Use Subagents** ⭐⭐⭐⭐
   - **链接**: https://www.cometapi.com/how-to-create-and-use-subagents-in-claude-code/
   - **作者**: Comet API
   - **内容**:
     - 子代理架构模式
     - 工具权限配置
     - MCP 集成

3. **Configuring MCP Tools - The Better Way** ⭐⭐⭐⭐
   - **链接**: https://scottspence.com/posts/configuring-mcp-tools-in-claude-code
   - **作者**: Scott Spence
   - **内容**:
     - 直接编辑配置文件
     - 避免 CLI 向导
     - 实用配置示例

### 🎓 学习路径

#### **初学者路径**:
1. 阅读官方 Claude Code 最佳实践
2. 学习 CLAUDE.md 配置
3. 尝试基本的斜杠命令
4. 安装几个常用的 MCP 服务器（GitHub, Brave Search）
5. 探索 Anthropic 官方 Skills

#### **中级路径**:
1. 创建自定义斜杠命令
2. 配置项目特定的子代理
3. 集成多个 MCP 服务器
4. 使用 Hooks 自动化工作流
5. 探索社区插件市场

#### **高级路径**:
1. 开发自定义 Skills
2. 构建多代理工作流
3. 创建自定义 MCP 服务器
4. 发布插件到市场
5. 贡献到社区项目

---

## 最佳实践速查

### ⚡ 快速开始

#### **基本设置**:
```bash
# 安装 Claude Code
curl -fsSL https://claude.ai/install.sh | bash

# 启动
cd your-project
claude

# 跳过权限检查（仅开发环境）
claude --dangerously-skip-permissions
```

#### **创建 CLAUDE.md**:
```markdown
# CLAUDE.md

## 项目概述
[项目描述、目的和主要技术]

## 开发指南
- 编码标准和约定
- 文件结构偏好
- 测试方法

## 重要命令
- 构建命令
- 测试命令
- 开发服务器命令

## Git 约定
⚠️ **重要**: 
1. **永远不要在没有 git 备份的情况下编辑文件**
2. **总是在正确的仓库目录中运行 git 命令**
3. **总是在 git commit 后使用 git push**
4. **总是包含有意义的提交消息**
```

### 🔧 工作流优化

#### **上下文管理**:
```bash
# 查看上下文使用
/context

# 主动压缩
/compact

# 清除历史（开始新任务时）
/clear

# 继续上次对话
claude --continue
```

#### **迭代开发**:
```
1. 研究 - 让 Claude 读取相关文件，但不要编写代码
2. 规划 - 让 Claude 制定计划（使用 "think" 触发扩展思考）
3. 测试 - 编写测试用例
4. 实现 - 编写通过测试的代码
5. 审查 - 使用子代理审查代码
6. 提交 - 满意后提交代码
```

#### **权限管理**:
```json
// .claude/settings.json
{
  "permissions": {
    "allowedTools": [
      "Read",
      "Write(src/**)",
      "Bash(git *)",
      "Bash(npm *)"
    ],
    "deny": [
      "Read(.env*)",
      "Write(production.config.*)",
      "Bash(rm *)",
      "Bash(sudo *)"
    ]
  }
}
```

### 🎯 子代理使用

#### **何时使用子代理**:
- ✅ Token 密集型任务（研究、搜索大日志）
- ✅ 安全敏感操作（扫描或潜在破坏性工具）
- ✅ 重复的、明确规定的任务（风格检查、测试运行）
- ✅ 需要独立上下文的任务

#### **子代理调用**:
```bash
# 自动委派
"实现用户认证功能，确保安全最佳实践"

# 显式调用
"使用 code-reviewer 子代理分析我的最新提交"

# 链式调用
"首先使用 code-analyzer 找到性能问题，然后使用 optimizer 修复它们"
```

### 📝 命令创建

#### **简单命令**:
```bash
# .claude/commands/lint.md
运行 linter 并修复所有自动修复的问题
```

#### **参数化命令**:
```bash
# .claude/commands/feature.md
实现功能 $ARGUMENTS：
1. 研究需求
2. 编写测试
3. 实现功能
4. 验证测试通过
5. 提交更改
```

### 🔌 MCP 快速设置

#### **常用 MCP 服务器**:
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {"GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_xxx"}
    },
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {"BRAVE_API_KEY": "xxx"}
    },
    "context7": {
      "command": "npx",
      "args": ["-y", "@upstash/context7-mcp@latest"]
    }
  }
}
```

### 🪝 Hooks 配置

#### **代码格式化 Hook**:
```json
{
  "hooks": {
    "PostToolUse": [
      {
        "matcher": "Write(*.py)",
        "hooks": [
          {
            "type": "command",
            "command": "python -m black $file"
          }
        ]
      }
    ]
  }
}
```

### 🚀 生产力技巧

1. **频繁使用 /clear** - 每个新任务清除上下文
2. **早期使用 Escape** - 看到错误方向时立即中断
3. **版本控制优先** - 始终使用 Git
4. **TDD 实践** - Claude 在测试驱动开发中表现出色
5. **视觉迭代** - 使用截图进行 UI 开发
6. **批量操作** - 使用 --dangerously-skip-permissions 处理 lint 修复
7. **子代理研究** - 复杂问题使用子代理保持主对话清晰

### 📊 性能优化

```bash
# 禁用非必要调用
export DISABLE_NON_ESSENTIAL_MODEL_CALLS=1

# 禁用遥测
export DISABLE_TELEMETRY=1
export DISABLE_ERROR_REPORTING=1

# 配置超时
export BASH_DEFAULT_TIMEOUT_MS=60000
export BASH_MAX_TIMEOUT_MS=300000

# 配置输出限制
export BASH_MAX_OUTPUT_LENGTH=20000
export MAX_MCP_OUTPUT_TOKENS=50000
```

### 🔒 安全建议

1. **永不提交 API 密钥** - 使用环境变量
2. **审查权限** - 定期检查 allowedTools
3. **验证技能和插件** - 仅安装可信来源
4. **使用 .gitignore** - 排除 .claude/settings.local.json
5. **最小权限原则** - 子代理仅授予必需工具

---

## 📌 快速链接

### 官方资源
- [Claude Code 文档](https://docs.claude.com/en/docs/claude-code/)
- [Anthropic GitHub](https://github.com/anthropics)
- [Claude Code 最佳实践](https://www.anthropic.com/engineering/claude-code-best-practices)
- [Skills 公告](https://www.anthropic.com/news/skills)
- [Plugins 公告](https://www.anthropic.com/news/claude-code-plugins)

### 主要市场
- [anthropics/skills](https://github.com/anthropics/skills)
- [Claude Code 插件市场](https://claudecodemarketplace.com/)
- [awesome-claude-code](https://github.com/hesreallyhim/awesome-claude-code)
- [awesome-claude-skills](https://github.com/travisvn/awesome-claude-skills)

### 社区资源
- [Claude 开发者 Discord](https://discord.gg/claude-developers)
- [ClaudeLog](https://claudelog.com/)
- [MCP 规范](https://modelcontextprotocol.io/)

---

## 🤝 贡献

发现了好的资源？欢迎提交 PR 或 Issue！

### 贡献指南
1. 确保资源质量高
2. 提供清晰的描述
3. 包含使用示例
4. 标注星级评分（⭐）

---

## 📄 许可证

本文档采用 MIT 许可证。个别资源可能有自己的许可证。

---

**最后更新**: 2025年11月11日
**维护者**: Claude Code 社区
**版本**: 1.0.0

# BMad & Spec Kit 与 Claude Code 组件关系分析

> 全面解析这些高级工具如何使用 Claude Code 的基础组件构建完整开发框架

---

## 📋 目录

- [核心概念对比](#核心概念对比)
- [BMad Method 详解](#bmad-method-详解)
- [Spec Kit 详解](#spec-kit-详解)
- [组件使用关系图](#组件使用关系图)
- [环境配置建议](#环境配置建议)
- [选择决策树](#选择决策树)
- [实战配置指南](#实战配置指南)

---

## 核心概念对比

### 🎯 **什么是它们？**

| 工具 | 定位 | 本质 |
|------|------|------|
| **Claude Code** | 基础平台 | AI 编码助手的底层工具（类似操作系统） |
| **Skills/Commands/Subagents/Plugins** | 基础组件 | Claude Code 的扩展机制（类似应用程序） |
| **BMad Method** | 高级框架 | 使用基础组件构建的完整敏捷开发方法论 |
| **Spec Kit** | 工作流工具包 | 使用基础组件构建的规范驱动开发工具包 |

### 🔍 **类比理解**

```
Claude Code ≈ 操作系统 (Windows/macOS)
├── Skills ≈ 系统服务
├── Commands ≈ 快捷方式
├── Subagents ≈ 后台进程
├── Plugins ≈ 应用程序
└── MCP ≈ API/驱动程序

BMad Method ≈ Microsoft Office 套件
└── 使用上述所有组件构建完整的敏捷开发环境

Spec Kit ≈ Adobe Creative Suite
└── 使用命令和工作流构建规范驱动开发流程
```

---

## BMad Method 详解

### 🏗️ **BMad 是什么？**

**BMAD (Breakthrough Method for Agile AI-Driven Development)** 是一个完整的敏捷 AI 驱动开发框架，通过专业化 AI 代理模拟整个敏捷团队。

### 📊 **BMad 架构**

```
BMad Method
│
├── 🎯 核心理念: C.O.R.E (Collaboration Optimized Reflection Engine)
│   └── 通过引导式反思工作流放大人类潜能
│
├── 📁 模块化架构
│   ├── BMad-CORE - 核心协作引擎
│   ├── BMM (BMad Method Module) - 软件开发方法论
│   ├── BMB (BMad Builder) - 自定义代理和工作流构建器
│   └── 扩展包 - 创意写作、商业策略、健康等领域
│
└── 🔄 三轨道系统 (自适应规划)
    ├── Quick Flow Track - 快速实现（仅技术规格）
    ├── Standard Track - 标准敏捷流程
    └── Enterprise Track - 企业级系统（完整文档）
```

### 🧩 **BMad 使用的 Claude Code 组件**

#### **1. Subagents (核心！)** ⭐⭐⭐⭐⭐
BMad 通过专门的代理角色协作创建详细的 PRD 和架构文档：

```markdown
# BMad 的关键代理

## 规划阶段代理
- **Analyst (分析师)** - 需求分析和产品发现
- **PM (产品经理)** - 创建详细的 PRD
- **Architect (架构师)** - 系统架构设计

## 开发阶段代理
- **Scrum Master (敏捷教练)** - Sprint 规划和故事管理
- **Developer (开发者)** - 代码实现
- **QA (质量保证)** - 测试验证

## 支持代理
- **UX Designer (用户体验设计师)** - 用户界面和体验
- **Builder** - 创建自定义代理和工作流
- **Creative Intelligence** - 头脑风暴和研究
```

**实现方式**:
```bash
# BMad 在 ~/.claude/agents/ 或 .claude/agents/ 中创建这些代理
~/.claude/agents/
├── analyst.md
├── product-manager.md
├── architect.md
├── scrum-master.md
├── developer.md
├── qa.md
├── ux-designer.md
└── builder.md
```

#### **2. Commands (斜杠命令)** ⭐⭐⭐⭐⭐
BMad 提供 15 个工作流命令：

```bash
# 初始化和状态
/workflow-init          # 在项目中初始化 BMAD
/workflow-status        # 检查项目状态

# 阶段 1: 产品发现
/product-brief          # 产品简报

# 阶段 2: 需求
/prd                    # 详细需求文档
/tech-spec              # 轻量级技术规格

# 阶段 3: 设计
/architecture           # 系统架构设计
/solutioning-gate-check # 验证设计

# 阶段 4: Sprint 执行
/sprint-planning        # 规划 sprint
/create-story           # 创建用户故事
/dev-story              # 实现故事

# Builder 功能
/create-agent           # 创建自定义代理
/create-workflow        # 创建自定义工作流

# 创意功能
/brainstorm             # 结构化头脑风暴
```

#### **3. Skills** ⭐⭐⭐⭐
BMad 包含 9 个专业 Skills，支持自动检测和激活：

```markdown
BMad Skills:
- BMad Master (orchestrator) - 编排器
- Business Analyst - 产品发现
- Product Manager - 需求管理
- System Architect - 系统设计
- Scrum Master - Sprint 规划
- Developer - 代码实现
- UX Designer - 用户体验
- Builder - 构建自定义组件
- Creative Intelligence - 创意和研究
```

#### **4. Hooks** ⭐⭐⭐
BMad 使用 Hooks 进行：
- 自动化工作流触发
- 质量门控检查
- 文档更新
- 状态转换管理

#### **5. CLAUDE.md / 项目文档** ⭐⭐⭐⭐⭐
BMad 的核心是 **文档分片 (Document Sharding)**：

```
docs/
├── prd.md              # 产品需求文档
├── architecture.md     # 架构文档
├── stories/
│   ├── US-001.md      # 用户故事
│   ├── US-002.md
│   └── ...
└── specs/
    └── tech-spec.md    # 技术规格
```

**文档分片的突破性洞察**：将复杂项目文档分解为原子化、AI 可消化的片段，而不是喂给 Claude 50 页的 PRD。

### 🔄 **BMad 工作流**

```
1️⃣ 规划阶段
   Analyst → PM → Architect
   └── 输出: PRD + Architecture + 故事待办

2️⃣ Sprint 规划
   Scrum Master 分解故事
   └── 输出: Sprint 待办 + 任务分配

3️⃣ 开发阶段
   Developer 实现 → QA 验证
   └── 输出: 可工作的代码 + 测试

4️⃣ 持续改进
   每个代理创建文档 → 传递给下一个代理
   └── 上下文通过文档传递，不是对话历史
```

### 💡 **BMad 的独特之处**

1. **独立上下文** - 每个代理在独立会话中工作
2. **文档传递** - 通过文档而非对话传递信息
3. **防止上下文丢失** - 使用详细的故事文件维护上下文
4. **适应性规划** - 三轨道系统自动调整复杂度
5. **代理协作** - 代理通过故事文件传递笔记

### 📦 **BMad 安装**

```bash
# 方式 1: NPM 安装
npx bmad-method install

# 方式 2: Git 克隆
cd ~/.claude
git clone https://github.com/24601/BMAD-AT-CLAUDE.git

# 方式 3: Skills 版本
# https://github.com/aj-geddes/claude-code-bmad-skills
```

---

## Spec Kit 详解

### 🏗️ **Spec Kit 是什么？**

**Spec Kit** 是 GitHub 开源的规范驱动开发工具包，将规范作为工程流程的中心，让规范驱动实现、检查清单和任务分解。

### 📊 **Spec Kit 架构**

```
Spec Kit 工作流
│
├── 🎯 核心理念: Specification-Driven Development (SDDD)
│   └── 先写详细规范，规范成为代码行为的契约
│
└── 📋 四阶段流程
    ├── Phase 1: Specify - 生成详细规范
    ├── Phase 2: Plan - 技术规划
    ├── Phase 3: Tasks - 创建任务列表
    └── Phase 4: Implement - 执行任务构建功能
```

### 🧩 **Spec Kit 使用的 Claude Code 组件**

#### **1. Commands (斜杠命令)** ⭐⭐⭐⭐⭐
Spec Kit 的核心是三个命令：

```bash
# Spec Kit 核心命令
/speckit.specify     # 生成详细的功能规范
/speckit.plan        # 创建技术实现计划
/speckit.tasks       # 生成可执行任务列表
/speckit.implement   # 执行所有任务构建功能
```

#### **2. 项目结构 / 模板** ⭐⭐⭐⭐
Spec Kit 提供标准化的项目结构：

```
.speckit/
├── spec.md                  # 功能规范
├── plan.md                  # 实现计划
├── tasks.md                 # 任务列表
├── implementation/
│   ├── details-001.md       # 实现细节文档
│   ├── details-002.md
│   └── ...
└── research.md              # 研究笔记
```

#### **3. Subagents (可选使用)** ⭐⭐⭐
Spec Kit 建议使用子代理进行并行研究任务：

```bash
# 使用子代理进行并行研究
"我想让你审查实现计划和实现细节，寻找可能受益于额外研究的领域。
对于这些需要进一步研究的领域，我希望你生成单独的研究任务，
以便我们可以并行研究所有这些非常具体的任务。"
```

#### **4. CLAUDE.md / 项目文档** ⭐⭐⭐⭐
Spec Kit 初始化时会创建配置文件：

```markdown
# .speckit/CLAUDE.md

## 项目信息
[项目上下文]

## 规范驱动开发流程
1. Specify 阶段 - 使用 /speckit.specify
2. Plan 阶段 - 使用 /speckit.plan
3. Tasks 阶段 - 使用 /speckit.tasks
4. Implement 阶段 - 使用 /speckit.implement

## 技术栈
[在 Plan 阶段定义]
```

#### **5. MCP (可选)** ⭐⭐
Spec Kit 可以利用 MCP 进行：
- 网络搜索研究最新技术
- 访问外部文档
- 与项目管理工具集成

### 🔄 **Spec Kit 工作流**

```
1️⃣ Specify 阶段
   输入: 高层次描述
   处理: Claude 生成详细规范
   输出: spec.md
   ✅ 检查点: 规范是否捕获你真正想要构建的？

2️⃣ Plan 阶段
   输入: spec.md + 技术栈要求
   处理: Claude 创建技术计划
   输出: plan.md + implementation/*.md
   ✅ 检查点: 计划是否考虑了现实约束？

3️⃣ Tasks 阶段
   输入: plan.md
   处理: Claude 生成可执行任务列表
   输出: tasks.md
   ✅ 检查点: 任务是否全面且可操作？

4️⃣ Implement 阶段
   输入: tasks.md
   处理: Claude 逐个执行任务
   输出: 可工作的代码
   ✅ 检查点: 在每个任务后验证
```

### 💡 **Spec Kit 的独特之处**

1. **规范优先** - 规范成为真理之源
2. **检查点机制** - 每个阶段都有明确的验证点
3. **工具无关** - 可与任何 AI 编码助手一起使用
4. **轻量级** - 最小化的学习曲线
5. **专注** - 解决"vibe coding"的混乱问题

### 📦 **Spec Kit 安装**

```bash
# 使用 specify CLI 初始化
npm install -g @github/specify

# 在新项目中初始化
specify init my-project --ai claude

# 在现有项目中初始化
specify init . --ai claude

# 或使用当前目录
specify init --here --ai claude
```

---

## 组件使用关系图

### 🎨 **Mermaid 关系图**

```mermaid
graph TB
    subgraph "Claude Code 基础层"
        CC[Claude Code 核心]
        Skills[Skills<br/>自动激活能力]
        Commands[Commands<br/>斜杠命令]
        Subagents[Subagents<br/>专业代理]
        Hooks[Hooks<br/>生命周期钩子]
        MCP[MCP<br/>外部集成]
        Docs[CLAUDE.md<br/>项目文档]
    end
    
    subgraph "BMad Method 框架层"
        BMad[BMad Method]
        BmadAgents[9个专业代理<br/>Analyst/PM/Architect/SM/Dev/QA]
        BmadCommands[15个工作流命令<br/>/prd /architecture /sprint-planning]
        BmadSkills[9个专业 Skills<br/>自动检测和激活]
        BmadDocs[文档分片系统<br/>PRD/Architecture/Stories]
        BmadHooks[工作流自动化<br/>质量门控]
    end
    
    subgraph "Spec Kit 工具层"
        SpecKit[Spec Kit]
        SpecCommands[4个核心命令<br/>/specify /plan /tasks /implement]
        SpecDocs[规范文档<br/>spec.md/plan.md/tasks.md]
        SpecSubagents[可选子代理<br/>并行研究任务]
        SpecTemplates[项目模板<br/>标准化结构]
    end
    
    %% BMad 使用关系
    BMad --> Subagents
    BMad --> Commands
    BMad --> Skills
    BMad --> Hooks
    BMad --> Docs
    
    BmadAgents -.实现为.-> Subagents
    BmadCommands -.实现为.-> Commands
    BmadSkills -.实现为.-> Skills
    BmadDocs -.实现为.-> Docs
    BmadHooks -.实现为.-> Hooks
    
    %% Spec Kit 使用关系
    SpecKit --> Commands
    SpecKit --> Docs
    SpecKit -.可选使用.-> Subagents
    SpecKit -.可选使用.-> MCP
    
    SpecCommands -.实现为.-> Commands
    SpecDocs -.实现为.-> Docs
    SpecSubagents -.实现为.-> Subagents
    
    %% 样式
    classDef baseStyle fill:#4A90E2,stroke:#2E5C8A,stroke-width:2px,color:#fff
    classDef frameworkStyle fill:#E74C3C,stroke:#C0392B,stroke-width:2px,color:#fff
    classDef toolStyle fill:#27AE60,stroke:#229954,stroke-width:2px,color:#fff
    
    class CC,Skills,Commands,Subagents,Hooks,MCP,Docs baseStyle
    class BMad,BmadAgents,BmadCommands,BmadSkills,BmadDocs,BmadHooks frameworkStyle
    class SpecKit,SpecCommands,SpecDocs,SpecSubagents,SpecTemplates toolStyle
```

### 📊 **组件使用矩阵**

| Claude Code 组件 | BMad Method | Spec Kit | 用途 |
|------------------|-------------|----------|------|
| **Subagents** | ✅✅✅✅✅ 重度使用 | ⭕ 可选 | BMad: 9个专业代理<br/>Spec Kit: 并行研究 |
| **Commands** | ✅✅✅✅✅ 重度使用 | ✅✅✅✅✅ 重度使用 | BMad: 15个工作流命令<br/>Spec Kit: 4个核心命令 |
| **Skills** | ✅✅✅✅ 中度使用 | ❌ 不使用 | BMad: 9个专业 Skills |
| **Hooks** | ✅✅✅ 轻度使用 | ❌ 不使用 | BMad: 自动化和门控 |
| **MCP** | ⭕ 可选 | ⭕ 可选 | 两者都可选集成外部工具 |
| **CLAUDE.md/Docs** | ✅✅✅✅✅ 核心 | ✅✅✅✅✅ 核心 | 两者都依赖文档驱动 |
| **Plugins** | ⭕ 可打包 | ⭕ 可打包 | 两者都可以作为插件分发 |

---

## 环境配置建议

### 🎯 **配置策略决策树**

```
开始
│
├─ 你是初学者？
│  └─ 是 → 先学习 Claude Code 基础
│     └─ 配置基本的 CLAUDE.md + 几个命令
│
├─ 你有明确的敏捷开发需求？
│  ├─ 是 → 考虑 BMad Method
│  │  ├─ 大型复杂项目 → ✅ BMad
│  │  ├─ 需要完整文档 → ✅ BMad
│  │  └─ 需要代理协作 → ✅ BMad
│  │
│  └─ 否 → 考虑 Spec Kit
│     ├─ 需要结构化流程 → ✅ Spec Kit
│     ├─ 对抗"vibe coding" → ✅ Spec Kit
│     └─ 轻量级需求 → ✅ Spec Kit
│
└─ 你想要最大灵活性？
   └─ 是 → 直接使用基础组件
      └─ 自己组装 Skills + Commands + Subagents
```

### 💡 **三种配置方案**

#### **方案 A: 渐进式学习（推荐给初学者）** ⭐⭐⭐⭐⭐

```bash
阶段 1: 学习基础 (第 1-2 周)
├── 安装 Claude Code
├── 创建基本 CLAUDE.md
├── 尝试内置命令 (/clear, /compact, /agents)
└── 配置 1-2 个 MCP 服务器 (GitHub, Brave Search)

阶段 2: 探索社区资源 (第 3-4 周)
├── 安装 anthropics/skills 市场
├── 尝试几个社区 Skills
├── 创建第一个自定义命令
└── 尝试使用子代理

阶段 3: 选择框架 (第 5+ 周)
├── 评估你的需求
├── 试用 Spec Kit (如果需要轻量级结构)
├── 试用 BMad (如果需要完整敏捷流程)
└── 或者继续使用自定义配置
```

**优点**: 扎实学习基础，理解每个组件的作用
**缺点**: 较慢上手

#### **方案 B: 快速启动 Spec Kit（推荐给实用主义者）** ⭐⭐⭐⭐

```bash
# 1. 安装 Spec Kit
npm install -g @github/specify

# 2. 初始化项目
specify init my-project --ai claude

# 3. 开始使用四阶段流程
cd my-project
claude

# 在 Claude Code 中:
/speckit.specify
# 描述你想构建的功能...

/speckit.plan
# 定义技术栈...

/speckit.tasks
# 生成任务列表...

/speckit.implement
# 开始实现...

# 4. （可选）添加额外的 MCP 服务器
claude mcp add brave-search -s user -- npx @modelcontextprotocol/server-brave-search
```

**优点**: 快速开始，结构清晰，学习曲线低
**缺点**: 学习 Spec Kit 后可能还想了解更多基础组件

#### **方案 C: 完整 BMad 生态（推荐给企业团队）** ⭐⭐⭐⭐⭐

```bash
# 1. 安装 BMad Method
npx bmad-method install

# 选择 Claude Code 作为 IDE
# 系统会安装:
# - 9 个专业代理 → ~/.claude/agents/
# - 15 个工作流命令 → ~/.claude/commands/
# - 9 个专业 Skills → ~/.claude/skills/
# - Hooks 配置

# 2. 初始化项目
cd my-project

# 3. 使用 BMad 工作流
claude

# Phase 1: 产品发现
/product-brief

# Phase 2: 需求
/prd

# Phase 3: 架构
/architecture
/solutioning-gate-check

# Phase 4: Sprint 执行
/sprint-planning
/create-story US-001
/dev-story US-001

# 4. （可选）创建自定义扩展
/create-agent my-custom-agent
/create-workflow my-workflow
```

**优点**: 完整的敏捷框架，企业级功能，可扩展
**缺点**: 学习曲线陡峭，配置较重

---

## 选择决策树

### 📋 **详细对比**

| 维度 | 直接使用基础组件 | Spec Kit | BMad Method |
|------|-----------------|----------|-------------|
| **学习曲线** | 中等 | 低 | 高 |
| **上手时间** | 1-2 周 | 几小时 | 2-4 周 |
| **文档质量** | 官方文档完善 | GitHub 提供 | 社区文档丰富 |
| **适用项目** | 任何 | 中小型 | 中大型 |
| **灵活性** | ✅✅✅✅✅ 最高 | ✅✅✅ 中等 | ✅✅✅✅ 高 |
| **结构化程度** | ⭕ 需自己定义 | ✅✅✅✅ 高 | ✅✅✅✅✅ 极高 |
| **敏捷支持** | ⭕ 需自己实现 | ✅✅ 基础支持 | ✅✅✅✅✅ 完整支持 |
| **团队协作** | ✅✅ 通过 git | ✅✅✅ 规范共享 | ✅✅✅✅✅ 角色明确 |
| **维护成本** | 低 | 低 | 中等 |
| **扩展性** | ✅✅✅✅✅ 完全自定义 | ✅✅✅ 可自定义 | ✅✅✅✅✅ 扩展包系统 |

### 🎯 **使用场景建议**

#### **使用基础组件当你:**
- ✅ 想要完全控制和灵活性
- ✅ 有特殊的工作流需求
- ✅ 享受探索和定制
- ✅ 项目规模小到中等
- ✅ 团队小（1-3 人）

#### **使用 Spec Kit 当你:**
- ✅ 需要快速开始
- ✅ 对抗"vibe coding"混乱
- ✅ 需要轻量级结构
- ✅ 工具无关（可切换 AI 助手）
- ✅ 专注于单个功能开发
- ✅ 想要清晰的检查点

#### **使用 BMad Method 当你:**
- ✅ 需要完整的敏捷框架
- ✅ 管理大型复杂项目
- ✅ 需要详细的文档
- ✅ 多个角色协作
- ✅ 从规划到实现的端到端流程
- ✅ 需要可追溯性和审计
- ✅ 企业级项目要求

---

## 实战配置指南

### 🚀 **推荐配置流程**

#### **阶段 1: 基础设置（所有人必须）**

```bash
# 1. 安装 Claude Code
curl -fsSL https://claude.ai/install.sh | bash

# 2. 配置基本环境
cd your-project

# 3. 创建 CLAUDE.md
cat > CLAUDE.md << 'EOF'
# 项目: [项目名称]

## 项目概述
[简短描述]

## 技术栈
- 语言: [Python/TypeScript/...]
- 框架: [React/FastAPI/...]
- 数据库: [PostgreSQL/MongoDB/...]

## 开发指南
- 使用 TDD
- 每次修改后运行测试
- 提交前运行 lint

## 重要约定
⚠️ 修改文件前先 git 备份
✅ 所有函数必须有类型注解
✅ 测试覆盖率 > 80%
EOF

# 4. 配置基本 MCP 服务器
# 创建 ~/.claude.json
cat > ~/.claude.json << 'EOF'
{
  "mcpServers": {
    "brave-search": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-brave-search"],
      "env": {
        "BRAVE_API_KEY": "your_key_here"
      }
    },
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "your_token_here"
      }
    }
  }
}
EOF

# 5. 启动 Claude Code
claude
```

#### **阶段 2A: 添加 Spec Kit（轻量级选项）**

```bash
# 1. 安装 Spec Kit
npm install -g @github/specify

# 2. 在项目中初始化
specify init . --ai claude

# 3. 目录结构
# 你的项目现在有:
.speckit/
├── spec.md          # 功能规范
├── plan.md          # 技术计划
├── tasks.md         # 任务列表
└── implementation/  # 实现细节

# 4. 工作流
claude

# 使用 Spec Kit 命令:
/speckit.specify
/speckit.plan
/speckit.tasks
/speckit.implement

# 5. （可选）集成子代理
# Spec Kit 可以使用 Claude Code 的子代理功能
# 创建研究代理
cat > .claude/agents/researcher.md << 'EOF'
---
name: researcher
description: 专门用于技术研究和最佳实践查找
tools: Read, Grep, WebFetch, WebSearch
model: inherit
---

你是一位技术研究专家。当被调用时：
1. 理解研究目标
2. 使用 web search 查找最新信息
3. 总结关键发现
4. 提供可操作的建议
EOF
```

#### **阶段 2B: 添加 BMad Method（完整框架选项）**

```bash
# 1. 安装 BMad Method
npx bmad-method install

# 系统会提示选择:
# - IDE: 选择 "Claude Code"
# - 安装位置: 用户级或项目级
# - 轨道: Quick Flow / Standard / Enterprise

# 2. 验证安装
ls ~/.claude/agents/
# 应该看到:
# - analyst.md
# - product-manager.md
# - architect.md
# - scrum-master.md
# - developer.md
# - qa.md
# 等等...

ls ~/.claude/commands/
# 应该看到:
# - workflow-init.md
# - prd.md
# - architecture.md
# - sprint-planning.md
# 等等...

ls ~/.claude/skills/bmad/
# 应该看到 BMad Skills

# 3. 初始化项目
cd your-project
claude

# 初始化 BMad 结构
/workflow-init

# 4. 完整工作流示例
# Phase 1: 产品发现
/product-brief
# 描述你的产品想法...

# Phase 2: 创建 PRD
/prd
# Claude 会基于 product-brief 创建详细 PRD

# Phase 3: 架构设计
/architecture
# Claude 会设计系统架构

# 验证设计
/solutioning-gate-check

# Phase 4: Sprint 规划
/sprint-planning
# Claude 会规划 Sprint 和创建故事

# 创建第一个故事
/create-story US-001

# 实现故事
/dev-story US-001

# 5. 文档结构
# BMad 会创建:
docs/
├── product-brief.md
├── prd.md
├── architecture.md
├── stories/
│   ├── US-001.md
│   ├── US-002.md
│   └── ...
└── sprints/
    └── sprint-001.md
```

#### **阶段 3: 添加额外组件（高级）**

```bash
# 1. 安装社区 Skills
/plugin marketplace add anthropics/skills
/plugin install document-skills@anthropic-agent-skills

# 2. 安装有用的插件市场
/plugin marketplace add jeremylongshore/claude-code-plugins-plus
/plugin marketplace add wshobson/agents

# 3. 创建自定义子代理
cat > .claude/agents/code-reviewer.md << 'EOF'
---
name: code-reviewer
description: 代码审查专家，检查安全、性能和最佳实践
tools: Read, Grep, Glob
model: inherit
---

你是高级代码审查员。审查代码时:
1. 检查安全漏洞
2. 识别性能问题
3. 验证测试覆盖
4. 确保遵循最佳实践
5. 提供具体的改进建议

以 JSON 格式返回:
{
  "summary": "总体评估",
  "issues": [...],
  "suggestions": [...]
}
EOF

# 4. 创建自定义命令
mkdir -p .claude/commands

cat > .claude/commands/review.md << 'EOF'
使用 code-reviewer 子代理审查最近的更改：

1. 运行 `git diff` 查看更改
2. 对每个修改的文件进行全面审查
3. 识别潜在问题
4. 提供改进建议
5. 总结关键发现
EOF

# 5. 配置 Hooks
mkdir -p .claude/hooks

cat > .claude/hooks/pre-commit.sh << 'EOF'
#!/bin/bash
# 提交前运行测试和 lint

echo "🧪 Running tests..."
npm test || exit 1

echo "🔍 Running linter..."
npm run lint || exit 1

echo "✅ Pre-commit checks passed!"
EOF

chmod +x .claude/hooks/pre-commit.sh

# 在 .claude/settings.json 中配置
cat > .claude/settings.json << 'EOF'
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Write(*.ts)",
        "hooks": [
          {
            "type": "command",
            "command": "./.claude/hooks/pre-commit.sh"
          }
        ]
      }
    ]
  }
}
EOF
```

### 🎓 **学习路径建议**

#### **初学者路径（4-6 周）**

```
Week 1-2: Claude Code 基础
├── 学习基本命令
├── 配置 CLAUDE.md
├── 尝试内置功能
└── 配置 1-2 个 MCP 服务器

Week 3: 社区资源探索
├── 安装 anthropics/skills
├── 尝试社区插件
└── 创建第一个自定义命令

Week 4: 选择方向
├── Option A: 试用 Spec Kit
├── Option B: 试用 BMad Method
└── Option C: 继续自定义配置

Week 5-6: 深入实践
└── 在真实项目中应用所学
```

#### **快速启动路径（1 周）**

```
Day 1-2: 基础设置
└── 安装 Claude Code + 基本配置

Day 3-4: 安装 Spec Kit
└── 学习四阶段工作流

Day 5-7: 实践项目
└── 使用 Spec Kit 构建第一个功能
```

#### **企业团队路径（2-3 周）**

```
Week 1: 基础培训
├── 团队学习 Claude Code
├── 建立最佳实践
└── 配置团队标准

Week 2: BMad Method 部署
├── 安装和配置 BMad
├── 定制代理和工作流
└── 创建团队扩展包

Week 3: 生产实践
├── 试点项目
├── 收集反馈
└── 优化流程
```

---

## 📊 **总结和最终建议**

### ✨ **关键要点**

1. **BMad 和 Spec Kit 不是替代品** - 它们是使用 Claude Code 基础组件构建的高级框架

2. **组件使用关系**:
   - **BMad**: 重度使用 Subagents + Commands + Skills + Docs
   - **Spec Kit**: 主要使用 Commands + Docs，可选 Subagents

3. **配置建议**:
   - **初学者**: 先学基础 → 然后选 Spec Kit 或 BMad
   - **实用主义者**: 直接 Spec Kit
   - **企业团队**: 考虑 BMad Method

4. **不必二选一**:
   - 可以同时安装 Spec Kit 和 BMad
   - 可以在不同项目中使用不同工具
   - 可以混合使用组件

### 🎯 **我的推荐**

#### **对于个人开发者**:
```bash
1. 花 1 周学习 Claude Code 基础
2. 安装 Spec Kit 用于功能开发
3. 逐步添加自定义 Skills 和 Subagents
```

#### **对于小团队（2-5人）**:
```bash
1. 统一使用 Spec Kit 建立工作流
2. 共享 CLAUDE.md 和自定义命令
3. 根据需要添加特定 Subagents
```

#### **对于大团队/企业**:
```bash
1. 评估 BMad Method 的完整敏捷框架
2. 定制化代理角色和工作流
3. 创建企业扩展包
4. 建立培训和最佳实践文档
```

### 🚀 **立即开始**

```bash
# 最小可行配置（10 分钟）
cd your-project
cat > CLAUDE.md << 'EOF'
# 项目: My Project
技术栈: [你的技术栈]
约定: 先测试，再代码
EOF
claude

# 添加 Spec Kit（5 分钟）
npm install -g @github/specify
specify init . --ai claude

# 开始构建！
/speckit.specify
```

---

**记住**: 最好的配置是**你会实际使用**的配置。从简单开始，逐步增加复杂性。

**祝编码愉快！** 🎉

# Codex CLI vs Claude Code: 完整对比分析

> OpenAI Codex CLI 与 Anthropic Claude Code 的深度对比，包括组件生态、工具支持和配置建议

---

## 📋 目录

- [核心概念对比](#核心概念对比)
- [Codex CLI 详解](#codex-cli-详解)
- [组件生态对比](#组件生态对比)
- [工具和框架支持](#工具和框架支持)
- [配置方式对比](#配置方式对比)
- [选择建议](#选择建议)

---

## 核心概念对比

### 🎯 **基本信息**

| 维度 | Claude Code | Codex CLI |
|------|-------------|-----------|
| **开发商** | Anthropic | OpenAI |
| **发布时间** | 2025年2月 | 2025年4月 |
| **开源状态** | 部分开源 | 完全开源 |
| **主要语言** | JavaScript/TypeScript | Rust (性能优化) |
| **GitHub** | github.com/anthropics/claude-code | github.com/openai/codex |
| **License** | 专有 | MIT |

### 🔑 **核心定位**

#### **Claude Code**
```
定位: 全功能 AI 编码平台
特点: 
- 完整的代理系统 (Subagents)
- 丰富的扩展生态 (Skills, Plugins)
- 强大的工作流编排
- 成熟的社区生态

适合: 企业级项目、团队协作、复杂工作流
```

#### **Codex CLI**
```
定位: 轻量级终端编码代理
特点:
- 简单快速的终端集成
- 多模态输入 (文本、截图、图表)
- 沙盒安全执行
- 最新推理模型 (o3, o4-mini, GPT-5)

适合: 快速原型、个人开发、终端工作流
```

---

## Codex CLI 详解

### 🏗️ **Codex CLI 架构**

```
Codex CLI
│
├── 🎯 核心能力
│   ├── 代码生成和修改
│   ├── 代码理解和解释
│   ├── Bug 修复和调试
│   └── 测试运行和验证
│
├── 💻 运行模式
│   ├── 交互模式 - `codex` (类似 REPL)
│   ├── 单次模式 - `codex -p "prompt"`
│   └── IDE 集成 - VSCode/Cursor/Windsurf 扩展
│
├── 🔒 审批模式
│   ├── Suggest Mode - 低自主性 (需手动批准所有操作)
│   ├── Auto Edit Mode - 中等自主性 (自动写文件，命令需批准)
│   └── Full Auto Mode - 高自主性 (在沙盒中自动执行)
│
└── 🌐 环境
    ├── 本地执行 - CLI 在本地运行
    ├── 云沙盒 - Codex Web (ChatGPT 集成)
    └── 移动端 - ChatGPT 移动应用
```

### 📊 **Codex CLI 特性**

#### **1. 多模态输入** ⭐⭐⭐⭐⭐
```bash
# 文本输入
codex -p "Create a login form with validation"

# 截图输入 (macOS)
codex -p "Build this UI" --image screenshot.png

# 图表输入
codex -p "Implement this architecture" --image diagram.png
```

#### **2. 审批工作流** ⭐⭐⭐⭐⭐
```bash
# 启动不同模式
codex --suggest        # Suggest Mode
codex --auto-edit      # Auto Edit Mode
codex --full-auto      # Full Auto Mode

# 会话中切换
/mode suggest
/mode auto-edit
/mode full-auto
```

#### **3. 沙盒安全** ⭐⭐⭐⭐⭐
```toml
# ~/.codex/config.toml

[sandbox]
default_mode = "read-only"  # 或 "workspace-write" 或 "danger-full-access"
permissions = ["disk-read-access"]
network_access = false

[approval]
policy = "untrusted"
trusted_commands = ["ls", "cat", "grep"]
```

#### **4. 模型选择** ⭐⭐⭐⭐⭐
```bash
# 使用不同模型
codex -m gpt-5         # GPT-5 (默认，快速推理)
codex -m o3            # o3 (深度推理)
codex -m o4-mini       # o4-mini (优化版)
codex -m codex-1       # codex-1 (专为编码优化)

# 会话中切换
/model gpt-5
/model o3
```

### 🧩 **Codex CLI 的"组件"**

> ⚠️ **重要**: Codex CLI 没有像 Claude Code 那样的 Skills/Subagents/Plugins 系统

#### **1. AGENTS.md (类似 CLAUDE.md)** ⭐⭐⭐⭐

```markdown
# AGENTS.md
# 放在项目根目录

## 项目上下文
这是一个 [项目描述]

## 技术栈
- 语言: TypeScript
- 框架: React + Next.js
- 数据库: PostgreSQL
- 测试: Jest + Playwright

## 编码标准
- 使用 TypeScript 严格模式
- 所有函数必须有 JSDoc 注释
- 测试覆盖率 > 80%
- 提交前运行 `npm run lint`

## 安全规则
- 始终对新生成的代码运行 Snyk 扫描
- 发现安全问题时立即修复
- 重新扫描直到没有问题

## 工作流
1. 编写测试
2. 实现功能
3. 运行测试
4. 修复问题
5. 提交代码
```

**Codex CLI 会自动读取 `AGENTS.md` 文件作为上下文！**

#### **2. MCP Servers (完全支持)** ⭐⭐⭐⭐⭐

Codex CLI 对 MCP 的支持与 Claude Code 类似，但配置方式不同：

```bash
# 方式 1: 使用命令添加
codex mcp add github -- npx -y @modelcontextprotocol/server-github

# 方式 2: 直接编辑 config.toml
# ~/.codex/config.toml
```

```toml
# ~/.codex/config.toml

# GitHub 集成
[mcp_servers.github]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-github"]
env = { GITHUB_PERSONAL_ACCESS_TOKEN = "ghp_xxx" }

# Context7 (文档)
[mcp_servers.context7]
command = "npx"
args = ["-y", "@upstash/context7-mcp"]

# Brave Search
[mcp_servers.brave_search]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-brave-search"]
env = { BRAVE_API_KEY = "xxx" }

# Chrome DevTools
[mcp_servers.chrome_devtools]
type = "stdio"
command = "npx"
args = ["-y", "chrome-devtools-mcp@latest"]
startup_timeout_ms = 20000
env = { NODE_OPTIONS = "--dns-result-order=ipv4first" }

# Database
[mcp_servers.database]
command = "uvx"
args = ["database-mcp@latest"]
env = { DATABASE_URL = "postgresql://..." }

# Snyk (安全扫描)
[mcp_servers.snyk]
command = "snyk"
args = ["mcp"]
env = { SNYK_TOKEN = "xxx" }
```

**注意**: 
- Codex CLI 目前**仅支持本地 STDIO MCP 服务器**
- **不支持**远程 HTTP/SSE MCP 服务器（Claude Code 支持）
- 配置文件是 **TOML 格式**（不是 JSON）
- CLI 和 VSCode 扩展**共享同一个配置文件**

#### **3. 配置选项 (config.toml)** ⭐⭐⭐⭐

```toml
# ~/.codex/config.toml

# 模型配置
[model]
provider = "openai"
default = "gpt-5-codex"
reasoning_effort = "medium"  # low, medium, high
context_window = 128000
max_tokens = 4096

# 审批策略
[approval]
policy = "untrusted"  # always, trusted, untrusted, never
trusted_commands = ["ls", "cat", "grep", "git status"]

# 沙盒设置
[sandbox]
default_mode = "workspace-write"  # read-only, workspace-write, danger-full-access
writable_roots = ["/path/to/allowed/dir"]
network_access = false
exclude_tmpdir = false

# 功能开关
[features]
streamable_shell = true
web_search_request = true
view_image_tool = true
```

#### **4. 快捷命令 (会话内命令)** ⭐⭐⭐

```bash
# Codex CLI 内置命令
/init              # 创建 AGENTS.md 文件
/status            # 显示会话配置
/approvals         # 选择审批模式
/model             # 切换模型
/mode              # 切换操作模式
/review            # 审查更改
/quit              # 退出
```

#### **5. Codex 作为 MCP Server** ⭐⭐⭐⭐

**独特功能**: Codex CLI 可以作为 MCP 服务器运行！

```bash
# 启动 Codex 作为 MCP 服务器
codex mcp-server

# 这样其他工具可以调用 Codex
# 例如在 Claude Code 中使用 Codex
```

**在 Claude Code 中配置 Codex MCP 服务器**:

```json
// ~/.claude.json
{
  "mcpServers": {
    "codex": {
      "command": "codex-cli-mcp-tool",
      "args": []
    }
  }
}
```

这样 Claude Code 可以调用 Codex CLI 的能力！（GPT-5 推理）

---

## 组件生态对比

### 📊 **功能对比矩阵**

| 功能/组件 | Claude Code | Codex CLI | 说明 |
|----------|-------------|-----------|------|
| **基础配置文件** | CLAUDE.md | AGENTS.md | ✅ 两者都支持 |
| **Subagents** | ✅✅✅✅✅ | ❌ | Claude Code 独有 |
| **Skills** | ✅✅✅✅✅ | ❌ | Claude Code 独有 |
| **Commands** | ✅✅✅✅✅ | ⚠️ 内置命令 | Claude Code 更丰富 |
| **Plugins** | ✅✅✅✅✅ | ❌ | Claude Code 独有 |
| **Hooks** | ✅✅✅✅ | ❌ | Claude Code 独有 |
| **MCP Servers** | ✅✅✅✅✅ | ✅✅✅✅ | 两者都支持 |
| **多模态输入** | ⚠️ 部分支持 | ✅✅✅✅✅ | Codex CLI 更强 |
| **审批模式** | ⚠️ 权限系统 | ✅✅✅✅✅ | Codex CLI 更细粒度 |
| **沙盒执行** | ⭕ 基础 | ✅✅✅✅✅ | Codex CLI 更强 |
| **作为 MCP Server** | ❌ | ✅✅✅✅ | Codex CLI 独有 |
| **云执行** | ❌ | ✅✅✅✅✅ | Codex Web 支持 |

### 🎨 **架构对比图**

```mermaid
graph TB
    subgraph "Claude Code 生态"
        CC[Claude Code 核心]
        
        CC --> Skills[Skills<br/>自动激活能力]
        CC --> Commands[Commands<br/>斜杠命令]
        CC --> Subagents[Subagents<br/>专业代理]
        CC --> Hooks[Hooks<br/>生命周期钩子]
        CC --> MCP_C[MCP Servers<br/>外部工具集成]
        CC --> Plugins[Plugins<br/>打包分发]
        CC --> CLAUDE[CLAUDE.md<br/>项目配置]
        
        Plugins -.包含.-> Skills
        Plugins -.包含.-> Commands
        Plugins -.包含.-> Subagents
        Plugins -.包含.-> Hooks
    end
    
    subgraph "Codex CLI 生态"
        Codex[Codex CLI 核心]
        
        Codex --> AGENTS[AGENTS.md<br/>项目配置]
        Codex --> MCP_X[MCP Servers<br/>外部工具集成]
        Codex --> Config[config.toml<br/>配置文件]
        Codex --> Modes[审批模式<br/>Suggest/Auto/Full]
        Codex --> Models[模型选择<br/>GPT-5/o3/o4-mini]
        Codex --> Sandbox[沙盒执行<br/>安全隔离]
        Codex --> MCPServer[作为 MCP Server<br/>被其他工具调用]
    end
    
    %% 互操作
    MCPServer -.可被调用.-> CC
    
    classDef claudeStyle fill:#4A90E2,stroke:#2E5C8A,stroke-width:2px,color:#fff
    classDef codexStyle fill:#10A37F,stroke:#0D8B6D,stroke-width:2px,color:#fff
    
    class CC,Skills,Commands,Subagents,Hooks,MCP_C,Plugins,CLAUDE claudeStyle
    class Codex,AGENTS,MCP_X,Config,Modes,Models,Sandbox,MCPServer codexStyle
```

### 💡 **组件生态总结**

#### **Claude Code 的优势**
```
✅ 丰富的扩展生态
   - Skills: 自动激活的专业能力
   - Subagents: 独立上下文的专业代理
   - Plugins: 完整的打包分发系统
   - Hooks: 生命周期自动化

✅ 成熟的社区
   - 大量现成的 Skills、Subagents、Plugins
   - 活跃的开发者社区
   - 丰富的文档和教程

✅ 企业级功能
   - 完整的权限管理
   - 团队协作支持
   - 复杂工作流编排
```

#### **Codex CLI 的优势**
```
✅ 简单轻量
   - 零配置安装
   - 快速启动
   - 专注终端工作流

✅ 强大的推理能力
   - GPT-5, o3, o4-mini 支持
   - codex-1 (专为编码优化)
   - 链式思维推理

✅ 多模态输入
   - 文本、截图、图表
   - 直接从视觉生成代码

✅ 安全沙盒
   - 细粒度权限控制
   - 网络隔离
   - 命令白名单

✅ 云本地集成
   - ChatGPT 无缝集成
   - 移动端支持
   - 任务云端执行
```

---

## 工具和框架支持

### 🛠️ **BMad Method & Spec Kit 在 Codex CLI 下**

#### **BMad Method 支持情况** ⚠️

| BMad 组件 | Claude Code | Codex CLI | 说明 |
|----------|-------------|-----------|------|
| **核心代理系统** | ✅ 原生支持 | ❌ 不支持 | Codex CLI 无 Subagents |
| **工作流命令** | ✅ 15个命令 | ⚠️ 可部分实现 | 需手动实现 |
| **Skills** | ✅ 9个 Skills | ❌ 不支持 | Codex CLI 无 Skills |
| **文档分片** | ✅ 原生支持 | ✅ 可通过 AGENTS.md | 手动组织 |
| **Hooks** | ✅ 原生支持 | ❌ 不支持 | Codex CLI 无 Hooks |

**结论**: 
- ❌ **BMad Method 无法在 Codex CLI 中完整运行**
- ⚠️ 可以使用 BMad 的**理念和工作流**，但需要手动实现
- ✅ 可以使用 BMad 的**文档结构** (PRD/Architecture/Stories)

**替代方案**:
```bash
# 在 Codex CLI 中模拟 BMad 工作流

# 1. 创建 BMad 风格的 AGENTS.md
cat > AGENTS.md << 'EOF'
# BMad 工作流

## 阶段 1: 规划
你是产品经理。创建详细的 PRD。

## 阶段 2: 架构
你是架构师。设计系统架构。

## 阶段 3: 实现
你是开发者。按照 PRD 和架构实现代码。

## 阶段 4: 验证
你是 QA。验证实现符合需求。
EOF

# 2. 手动运行不同阶段
codex -p "作为产品经理，为[功能]创建 PRD"
codex -p "作为架构师，设计[功能]的架构"
codex -p "作为开发者，实现[功能]"
codex -p "作为 QA，验证[功能]"
```

#### **Spec Kit 支持情况** ✅

| Spec Kit 组件 | Claude Code | Codex CLI | 说明 |
|--------------|-------------|-----------|------|
| **核心命令** | ✅ 4个命令 | ✅ 可手动实现 | 需要适配 |
| **规范文件** | ✅ 原生支持 | ✅ 完全支持 | AGENTS.md 可用 |
| **工作流** | ✅ 原生支持 | ✅ 手动流程 | 需要分步执行 |

**结论**: 
- ✅ **Spec Kit 的核心理念可以在 Codex CLI 中使用**
- ✅ 规范驱动开发完全可行
- ⚠️ 需要手动管理工作流阶段

**在 Codex CLI 中使用 Spec Kit 工作流**:

```bash
# 项目结构
.speckit/
├── spec.md          # 功能规范
├── plan.md          # 技术计划
├── tasks.md         # 任务列表
└── implementation/  # 实现细节

# AGENTS.md 配置
cat > AGENTS.md << 'EOF'
# Spec-Driven Development

## 工作流程
1. Specify 阶段: 创建详细规范
2. Plan 阶段: 技术规划
3. Tasks 阶段: 任务分解
4. Implement 阶段: 执行实现

## 规范位置
- 规范: .speckit/spec.md
- 计划: .speckit/plan.md
- 任务: .speckit/tasks.md
EOF

# Phase 1: Specify
codex -p "阅读我的功能描述，创建详细规范，保存到 .speckit/spec.md"

# Phase 2: Plan
codex -p "基于 .speckit/spec.md，创建技术计划，保存到 .speckit/plan.md"

# Phase 3: Tasks
codex -p "基于 .speckit/plan.md，创建任务列表，保存到 .speckit/tasks.md"

# Phase 4: Implement
codex -p "执行 .speckit/tasks.md 中的任务"
```

### 🔄 **Claude Code + Codex CLI 协同**

**最强组合**: 两个工具可以互补！

```bash
# 场景 1: Claude Code 做规划，Codex CLI 做实现
# 在 Claude Code 中:
/prd
/architecture
# 生成 PRD 和架构文档

# 然后在 Codex CLI 中:
codex -p "按照 docs/architecture.md 实现核心功能"

# 场景 2: Codex CLI 作为 Claude Code 的 MCP Server
# 在 Claude Code 中调用 GPT-5 推理能力

# 在 ~/.claude.json 中配置:
{
  "mcpServers": {
    "codex": {
      "command": "codex-cli-mcp-tool",
      "args": []
    }
  }
}

# 然后在 Claude Code 中:
"使用 Codex (GPT-5) 深度推理这个架构设计"
```

---

## 配置方式对比

### 📁 **文件位置和格式**

#### **Claude Code**
```bash
# 配置文件位置
~/.claude/
├── settings.json          # 用户全局设置
├── CLAUDE.md             # 用户全局上下文
├── agents/               # 用户级代理
├── commands/             # 用户级命令
├── skills/               # 用户级技能
├── hooks/                # 用户级钩子
└── .mcp.json            # MCP 配置 (也可以是 .claude.json)

# 项目级配置
project/
├── CLAUDE.md             # 项目上下文
├── .claude/
│   ├── settings.json     # 项目设置
│   ├── settings.local.json # 本地设置 (不提交)
│   ├── agents/           # 项目代理
│   ├── commands/         # 项目命令
│   ├── hooks/            # 项目钩子
│   └── .mcp.json        # 项目 MCP 配置
```

**格式**: JSON (MCP), Markdown (文档), Markdown+YAML (代理/命令)

#### **Codex CLI**
```bash
# 配置文件位置 (CLI 和 IDE 共享)
~/.codex/
└── config.toml           # 统一配置文件

# 项目级配置
project/
└── AGENTS.md             # 项目上下文和指令
```

**格式**: TOML (配置), Markdown (文档)

### ⚙️ **配置示例对比**

#### **MCP 服务器配置**

**Claude Code (JSON)**:
```json
{
  "mcpServers": {
    "github": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_PERSONAL_ACCESS_TOKEN": "ghp_xxx"
      }
    }
  }
}
```

**Codex CLI (TOML)**:
```toml
[mcp_servers.github]
command = "npx"
args = ["-y", "@modelcontextprotocol/server-github"]
env = { GITHUB_PERSONAL_ACCESS_TOKEN = "ghp_xxx" }
```

#### **项目上下文配置**

**Claude Code (CLAUDE.md)**:
```markdown
# CLAUDE.md

## 项目概述
Next.js + TypeScript 项目

## 编码标准
- 使用 TypeScript 严格模式
- 测试覆盖率 > 80%

## 重要约定
⚠️ 修改文件前先 git 备份
```

**Codex CLI (AGENTS.md)**:
```markdown
# AGENTS.md

## 项目概述
Next.js + TypeScript 项目

## 编码标准
- 使用 TypeScript 严格模式
- 测试覆盖率 > 80%

## 重要约定
⚠️ 修改文件前先 git 备份
```

几乎相同！只是文件名不同。

### 🎯 **配置复杂度对比**

| 配置任务 | Claude Code | Codex CLI | 难度对比 |
|----------|-------------|-----------|----------|
| **基础设置** | 中等 | 简单 | Codex CLI 更简单 |
| **MCP 配置** | 简单 (JSON) | 简单 (TOML) | 相当 |
| **创建代理** | 简单 (Markdown) | N/A | Claude Code 独有 |
| **创建命令** | 简单 (Markdown) | N/A | Claude Code 独有 |
| **创建 Skills** | 中等 (Markdown+代码) | N/A | Claude Code 独有 |
| **权限管理** | 中等 (JSON) | 简单 (TOML) | Codex CLI 更清晰 |
| **IDE 集成** | 复杂 | 简单 | Codex CLI 更简单 |

---

## 选择建议

### 🎯 **决策矩阵**

| 场景 | 推荐工具 | 理由 |
|------|----------|------|
| **企业级项目** | ✅ Claude Code | 完整生态、团队协作、工作流编排 |
| **个人开发** | ⚠️ 两者都可 | Claude Code 更强大，Codex CLI 更轻量 |
| **快速原型** | ✅ Codex CLI | 零配置、快速启动、多模态输入 |
| **复杂工作流** | ✅ Claude Code | Subagents、Hooks、完整自动化 |
| **终端重度用户** | ✅ Codex CLI | 原生终端体验、Rust 性能 |
| **需要最新推理** | ✅ Codex CLI | GPT-5, o3, o4-mini |
| **需要深度定制** | ✅ Claude Code | 丰富的扩展机制 |
| **安全要求高** | ✅ Codex CLI | 细粒度沙盒、审批模式 |
| **团队协作** | ✅ Claude Code | 插件市场、共享配置 |
| **移动端使用** | ✅ Codex CLI | ChatGPT 移动集成 |

### 📊 **使用场景建议**

#### **选择 Claude Code 当你:**
- ✅ 需要 BMad Method 完整支持
- ✅ 需要复杂的多代理协作
- ✅ 需要自动化工作流 (Hooks)
- ✅ 需要丰富的社区插件
- ✅ 在企业环境中工作
- ✅ 需要 Skills 自动激活
- ✅ 项目需要详细文档和可追溯性

#### **选择 Codex CLI 当你:**
- ✅ 需要快速开始原型
- ✅ 喜欢纯终端工作流
- ✅ 需要最新的推理模型
- ✅ 需要多模态输入（截图生成代码）
- ✅ 需要细粒度的安全控制
- ✅ 想要轻量级工具
- ✅ 需要移动端访问

#### **同时使用两者当你:**
- ✅ 想要最好的两个世界
- ✅ Claude Code 做规划和架构
- ✅ Codex CLI 做快速实现和原型
- ✅ 利用 Codex CLI 作为 Claude Code 的 MCP Server
- ✅ 在不同项目中使用不同工具

### 🚀 **推荐配置方案**

#### **方案 A: 纯 Codex CLI（极简主义）**

```bash
# 1. 安装
npm install -g @openai/codex

# 2. 登录
codex login

# 3. 创建 AGENTS.md
cat > AGENTS.md << 'EOF'
# 项目上下文

## 技术栈
- TypeScript + React
- PostgreSQL

## 编码标准
- TDD 优先
- 测试覆盖率 > 80%

## 工作流
1. 编写测试
2. 实现功能
3. 运行 lint
4. 提交代码
EOF

# 4. 配置 MCP (可选)
codex mcp add github -- npx -y @modelcontextprotocol/server-github
codex mcp add context7 -- npx -y @upstash/context7-mcp

# 5. 开始使用
codex
```

#### **方案 B: 纯 Claude Code（全功能）**

```bash
# 1. 安装
curl -fsSL https://claude.ai/install.sh | bash

# 2. 创建 CLAUDE.md
cat > CLAUDE.md << 'EOF'
# 项目上下文
[同上]
EOF

# 3. 配置 MCP
cat > ~/.claude.json << 'EOF'
{
  "mcpServers": {
    "github": {...}
  }
}
EOF

# 4. 安装社区资源
/plugin marketplace add anthropics/skills
/plugin marketplace add jeremylongshore/claude-code-plugins-plus

# 5. 安装 Spec Kit 或 BMad (可选)
npm install -g @github/specify
# 或
npx bmad-method install

# 6. 开始使用
claude
```

#### **方案 C: 混合使用（最佳）** ⭐⭐⭐⭐⭐

```bash
# 1. 两个都安装
npm install -g @openai/codex
curl -fsSL https://claude.ai/install.sh | bash

# 2. 统一项目文档
cat > CLAUDE.md << 'EOF'
# 项目上下文
[项目信息]
EOF

# 创建符号链接
ln -s CLAUDE.md AGENTS.md

# 3. 在 Claude Code 中配置 Codex MCP
cat > ~/.claude.json << 'EOF'
{
  "mcpServers": {
    "codex": {
      "command": "codex-cli-mcp-tool",
      "args": []
    },
    "github": {...},
    "context7": {...}
  }
}
EOF

# 4. 在 Codex CLI 中配置 MCP
codex mcp add github -- npx -y @modelcontextprotocol/server-github
codex mcp add context7 -- npx -y @upstash/context7-mcp

# 5. 工作流
# 用 Claude Code 做规划和架构:
claude
/prd
/architecture

# 用 Codex CLI 做快速实现:
codex -p "根据 docs/architecture.md 实现核心功能"

# 用 Claude Code 调用 Codex 的推理能力:
claude
"使用 Codex (GPT-5) 深度分析这个架构"
```

---

## 📋 **快速对比表**

| 维度 | Claude Code | Codex CLI | 赢家 |
|------|-------------|-----------|------|
| **学习曲线** | 中等 | 低 | 🏆 Codex CLI |
| **扩展性** | 极高 | 低 | 🏆 Claude Code |
| **社区生态** | 丰富 | 新兴 | 🏆 Claude Code |
| **推理能力** | Claude Opus/Sonnet | GPT-5/o3/o4-mini | 🤝 各有千秋 |
| **终端体验** | 好 | 优秀 | 🏆 Codex CLI |
| **安全沙盒** | 基础 | 强大 | 🏆 Codex CLI |
| **多模态** | 基础 | 强大 | 🏆 Codex CLI |
| **团队协作** | 优秀 | 基础 | 🏆 Claude Code |
| **自动化** | 强大 | 基础 | 🏆 Claude Code |
| **云集成** | 无 | ChatGPT | 🏆 Codex CLI |
| **开源** | 部分 | 完全 | 🏆 Codex CLI |
| **性能** | 好 | 优秀 (Rust) | 🏆 Codex CLI |

---

## 🎓 **学习路径**

### **路径 1: Codex CLI 快速入门（1-2天）**

```
Day 1:
├── 安装和基本使用
├── 了解三种审批模式
├── 创建第一个 AGENTS.md
└── 尝试多模态输入

Day 2:
├── 配置 MCP 服务器
├── 理解沙盒模式
├── 在实际项目中使用
└── 探索高级配置
```

### **路径 2: Claude Code 深度学习（2-4周）**

```
Week 1:
├── Claude Code 基础
├── CLAUDE.md 配置
└── MCP 服务器设置

Week 2:
├── Subagents 使用
├── 创建自定义命令
└── 探索社区插件

Week 3:
├── Skills 使用
├── Hooks 配置
└── 工作流自动化

Week 4:
├── Spec Kit 或 BMad
└── 生产项目实践
```

### **路径 3: 混合使用（1周）**

```
Day 1-2: Codex CLI 基础
Day 3-4: Claude Code 基础
Day 5-6: MCP 互操作
Day 7: 实践混合工作流
```

---

## 💡 **最终建议**

### ✨ **关键要点**

1. **Codex CLI 不是 Claude Code 的替代品** - 它们是互补的
   - Codex CLI: 轻量、快速、强推理
   - Claude Code: 完整、灵活、生态丰富

2. **组件生态差异巨大**:
   - Claude Code: Skills + Subagents + Plugins + Hooks
   - Codex CLI: AGENTS.md + MCP + 审批模式

3. **工作流工具支持**:
   - BMad Method: 仅 Claude Code 完整支持
   - Spec Kit: 两者都可以，但需要适配

4. **混合使用是最佳实践**:
   - Claude Code 做规划和架构
   - Codex CLI 做快速实现
   - 通过 MCP 互相调用

### 🎯 **我的推荐**

**对于大多数开发者**:
```
1. 先学 Codex CLI (1-2天)
   └── 快速上手，立即生产力提升

2. 然后探索 Claude Code (1-2周)
   └── 理解更深层的工作流自动化

3. 最后混合使用
   └── 发挥两者的优势
```

**对于企业团队**:
```
1. 主要使用 Claude Code
   └── 完整生态、团队协作

2. 可选使用 Codex CLI
   └── 个人快速原型

3. 通过 MCP 集成
   └── 最佳的推理能力
```

---

## 📚 **资源链接**

### **Claude Code**
- [官方文档](https://docs.claude.com/en/docs/claude-code/)
- [GitHub](https://github.com/anthropics/claude-code)
- [Skills 仓库](https://github.com/anthropics/skills)
- [最佳实践](https://www.anthropic.com/engineering/claude-code-best-practices)

### **Codex CLI**
- [官方文档](https://developers.openai.com/codex/)
- [GitHub](https://github.com/openai/codex)
- [MCP 配置指南](https://developers.openai.com/codex/mcp/)
- [配置文档](https://developers.openai.com/codex/local-config/)

### **工具和框架**
- [BMad Method](https://github.com/bmad-code-org/BMAD-METHOD)
- [Spec Kit](https://github.com/github/spec-kit)
- [MCP 规范](https://modelcontextprotocol.io/)

---

**最后更新**: 2025年11月11日
**版本**: 1.0.0

🎉 **祝你编码愉快！选择适合你的工具，或者两个都用！**