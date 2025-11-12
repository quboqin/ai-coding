
# 第二章：Claude Code 模块系统深度解析

Claude Code 提供了一个强大且模块化的扩展系统，让开发者可以根据需求定制AI助手的行为和能力。理解这些模块之间的关系，不仅能让我们更好地使用工具，还能帮助我们设计出符合团队需求的自动化工作流。

## 2.1 模块关系架构图

首先，让我们通过一个可视化的架构图来理解Claude Code各个模块之间的关系：

> **理解关键关系**：
> - **Skills** 作为"方法论顾问"，为 Main Agent 和 Subagents 提供"如何做"的知识和流程指导
> - **Subagents** 作为"专业执行者"，负责独立完成复杂任务
> - **Skills** 侧重工具使用的流程和方法，**Subagents** 侧重任务的完整执行

```mermaid
graph TB
    %% 核心组件
    CC[Claude Code<br/>核心系统]

    %% 主要功能模块
    MainAgent[Main Agent<br/>主对话线程]

    %% 扩展机制
    Subagent[Subagents<br/>子代理<br/>独立上下文的专业AI助手]
    Skills[Skills<br/>技能<br/>方法论模块/工具使用指南]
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

    %% Skills 提供方法论指导
    Skills -.提供方法论.-> MainAgent
    Skills -.提供方法论.-> Subagent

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

---

## 2.2 核心模块详解

### 2.2.1 Main Agent（主代理）

**定义**: 你与之交互的主要AI对话线程，拥有完整的工具集和200k+ tokens上下文窗口。

**职责**:
- 理解用户需求并制定执行计划
- 调用各种工具（Read, Write, Edit, Bash等）
- 管理和调度Subagents
- 激活相关Skills
- 访问MCP服务器
- 响应Slash Commands

**特点**:
- 持久化会话历史
- 可访问项目的CLAUDE.md配置
- 支持并行工具调用
- 自动任务分解和执行

**使用场景**:
```bash
# 主代理处理复杂的多步骤任务
> "实现用户认证功能，包括注册、登录、JWT token、测试"

Main Agent 的执行流程：
1. 分析需求，理解要做什么
2. 查看 CLAUDE.md 了解项目约定
3. 激活相关 Skills（如果有测试相关的skill）
4. 可能调用 Subagent（如 security-auditor）审查安全性
5. 逐步执行：创建模型 → 实现控制器 → 添加路由 → 编写测试
6. 运行测试，根据结果调整
7. 返回最终结果
```

### 2.2.2 Subagents（子代理）

**定义**: 独立的AI助手，拥有自己的上下文窗口，专注于特定任务或领域。

**核心特性**:
- **独立上下文**: 每个Subagent有自己的200k tokens上下文
- **专业化**: 针对特定任务优化（代码审查、测试生成、安全审计等）
- **可配置工具**: 可限制Subagent只访问特定工具
- **可传递**: 可以将Main Agent的上下文传递给Subagent

**Subagent配置结构**:

```markdown
---
name: code-reviewer
description: 代码完成后使用此代理进行全面审查，检查正确性、风格一致性、性能和安全问题
tools: Read, Grep, Glob, Bash
model: inherit
---

你是一位高级代码审查员。被调用时：

1. **识别变更范围**
   - 运行 `git diff` 或 `git diff --staged`
   - 列出所有修改的文件

2. **代码分析**
   - 检查代码正确性（逻辑错误、边界条件）
   - 检查性能问题（O(n²)算法、内存泄漏）
   - 检查安全漏洞（SQL注入、XSS、CSRF）
   - 检查代码风格（是否符合项目约定）
   - 检查测试覆盖率

3. **输出格式**
   以JSON格式返回：
   ```json
   {
     "summary": "简短总结",
     "critical_issues": [],
     "warnings": [],
     "suggestions": [],
     "security_concerns": []
   }
   ```

记住：专注于修改的代码，不要重写整个项目。
```

**工具权限配置最佳实践**:

| Subagent类型 | 推荐工具集 | 原因 |
|-------------|----------|------|
| **审查员**（code-reviewer, auditor） | `Read, Grep, Glob, Bash(git diff, git log)` | 只读+查看变更历史 |
| **研究员**（analyzer, researcher） | `Read, Grep, Glob, WebFetch, WebSearch` | 只读+搜索 |
| **开发者**（developer, engineer） | `Read, Write, Edit, Bash, Glob, Grep, Git` | 全权限（含Git操作） |
| **测试员**（tester, qa） | `Read, Write, Bash, Glob, Grep, Git` | 读写+执行测试+Git |

**使用模式**:

```bash
# 显式调用
> "使用 code-reviewer subagent 审查我的PR"

# 自动委派（Main Agent决定使用哪个Subagent）
> "审查这段代码的安全性"
→ Main Agent自动选择 security-auditor subagent

# 链式调用
> "首先使用 analyzer subagent分析性能瓶颈，然后使用 optimizer subagent修复"
```

**流行的社区Subagents集合**:

1. **davepoon/claude-code-subagents-collection** ⭐⭐⭐⭐⭐
   - 43+ 专业subagents
   - 快速安装：
     ```bash
     git clone https://github.com/davepoon/claude-code-subagents-collection.git
     cd claude-code-subagents-collection
     find subagents -name "*.md" -exec cp {} ~/.claude/agents/ \;
     ```

2. **wshobson/agents** ⭐⭐⭐⭐⭐
   - 85个专业代理 + 15个多代理编排器
   - 包含工作流示例（如 `/full-stack-workflow`）

3. **VoltAgent/awesome-claude-code-subagents** ⭐⭐⭐⭐⭐
   - 100+ 生产就绪代理
   - 按领域分类（DevOps, 测试, 数据工程, ML等）

### 2.2.3 Skills（技能）

**定义**: 可复用的AI能力，会根据用户需求自动激活。

**核心特性**:
- **自动激活**: Claude根据对话内容自动判断是否需要激活某个skill
- **轻量级**: 每个skill仅占用30-50 tokens
- **可组合**: 多个skills可以同时激活并协同工作
- **便携**: 在Claude.ai、Claude Code和API中使用相同格式

**Skill结构**:

```markdown
---
name: project-structure-analyzer
description: 分析代码库结构，生成架构图和依赖关系
---

# Project Structure Analyzer

当用户询问项目结构、架构或依赖关系时，激活此技能。

## 分析步骤

1. **扫描项目结构**
   ```bash
   find . -type f -name "*.js" -o -name "*.ts" | head -50
   tree -L 3 -I 'node_modules|.git'
   ```

2. **识别关键文件**
   - package.json / requirements.txt
   - 配置文件（.env, config/）
   - 入口文件（index.js, main.py）
   - 路由定义（routes/, api/）

3. **生成架构图**（使用Mermaid）

4. **识别技术栈**
   - 框架（React, Express, FastAPI）
   - 数据库（PostgreSQL, MongoDB）
   - 工具（Webpack, Jest）

5. **输出结果**
   提供：
   - 项目结构树
   - 架构图（Mermaid）
   - 技术栈列表
   - 关键依赖分析

## 示例

用户: "这个项目是如何组织的？"
→ 激活此技能，分析并生成可视化结构
```

**官方Skills仓库**:
- https://github.com/anthropics/skills
- 包含：PDF处理、XLSX操作、Canvas设计、MCP服务器开发指南等

**社区Skills集合**:
1. **travisvn/awesome-claude-skills** - 策展的高质量skills列表
2. **ComposioHQ/awesome-claude-skills** - 包含跨500+应用集成
3. **obra/superpowers** - 20+ 核心技能库（TDD、调试、协作模式）

**创建自定义Skill**:

```markdown
---
name: api-doc-generator
description: 从代码自动生成OpenAPI/Swagger文档
---

# API Documentation Generator

自动从Express/FastAPI代码生成API文档。

## 支持的框架
- Express.js (Node.js)
- FastAPI (Python)
- Django REST Framework (Python)

## 生成流程

1. **识别路由定义**
   ```bash
   # Express
   grep -r "router\.(get|post|put|delete)" routes/
   
   # FastAPI
   grep -r "@app\.(get|post|put|delete)" app/
   ```

2. **提取API信息**
   - HTTP方法
   - URL路径
   - 请求参数
   - 请求体schema
   - 响应格式

3. **生成OpenAPI规范**
   ```yaml
   openapi: 3.0.0
   info:
     title: My API
     version: 1.0.0
   paths:
     /users:
       get:
         summary: List all users
         ...
   ```

4. **创建文档文件**
   - 输出到 `docs/api.yaml` 或 `docs/swagger.json`
   - 生成Markdown格式的可读文档

使用：
> "生成API文档"
→ 自动激活此技能，扫描代码，生成OpenAPI规范
```

#### 2.2.3.1 Skills vs Subagents：方法论 vs 执行者

理解 Skills 和 Subagents 的本质区别，是掌握 Claude Code 的关键。

**Skills（方法论模块/知识库）**：

- 📚 **本质**：提供"如何做某事"的知识、流程和最佳实践
- 🧭 **角色**：像老师/顾问，指导 Agents 完成任务
- 🪶 **轻量级**：30-50 tokens，自动激活，可组合
- 🔧 **侧重点**：工具使用的流程、步骤和方法论
- 📖 **典型场景**：
  - "如何分析项目结构"（使用 `find`, `tree`, `grep` 的方法）
  - "如何生成 API 文档"（从代码提取信息的步骤）
  - "如何进行代码审查"（检查清单和审查流程）
  - "如何调试错误"（定位问题的系统方法）

**Subagents（独立执行者/专业助手）**：

- 🤖 **本质**：独立的 AI 助手，能自主决策、推理和执行任务
- 💼 **角色**：专业的执行者，负责完成具体任务并交付结果
- 🏋️ **重量级**：200k tokens 独立上下文，完整的工具访问权限
- 🎯 **侧重点**：任务的完整执行、质量保证和结果交付
- 💡 **典型场景**：
  - code-reviewer：审查代码并给出详细评估报告
  - security-auditor：扫描安全漏洞并提供修复建议
  - test-engineer：生成测试用例、运行测试、分析覆盖率
  - architect：设计系统架构并生成架构文档

**协同工作示例**：

```
场景：用户要求"审查代码安全性"

1. Main Agent 接收请求
2. Main Agent 激活 "security-audit" Skill
   → Skill 提供方法论：
      - 检查 OWASP Top 10 漏洞
      - 使用 grep 搜索危险函数（eval, exec）
      - 检查 SQL 注入风险点
      - 验证输入验证逻辑
      - 扫描硬编码的密钥和凭证

3. Main Agent 调用 security-auditor Subagent
   → Subagent 按照 Skill 提供的方法论执行：
      - 实际运行 grep 命令扫描代码
      - 分析发现的问题的严重程度
      - 生成详细的安全报告
      - 提供具体的修复代码建议

4. Subagent 返回结果：
   {
     "critical_issues": [
       {
         "file": "api/auth.js",
         "line": 45,
         "issue": "SQL注入风险",
         "fix": "使用参数化查询"
       }
     ],
     "recommendations": [...]
   }
```

**类比理解**：

| 类比 | Skills | Subagents |
|------|--------|-----------|
| **餐厅** | 烹饪食谱（告诉你如何做菜） | 专业厨师（实际做菜的人） |
| **建筑** | 建筑规范和标准 | 建筑师和施工队 |
| **教育** | 教科书和教学大纲 | 老师和学生 |
| **编程** | 设计模式和最佳实践 | 开发人员 |

**何时使用 Skills vs Subagents**：

| 场景 | 使用 Skills | 使用 Subagents |
|------|-----------|--------------|
| **提供指导** | ✅ 定义"如何审查代码"的流程 | ❌ 不适合 |
| **执行任务** | ❌ 不执行，只提供方法 | ✅ 实际审查代码并生成报告 |
| **快速响应** | ✅ 30-50 tokens，几乎无延迟 | ⚠️ 需要独立上下文，稍慢 |
| **复杂推理** | ❌ 不推理，只提供知识 | ✅ 可以深度推理和决策 |
| **持久记忆** | ❌ 无状态 | ✅ 200k tokens 上下文 |
| **工具调用** | ❌ 不直接调用工具 | ✅ 可以调用所有授权工具 |

**最佳实践**：

1. **组合使用**：Skills 提供方法论，Subagents 执行任务
2. **分层设计**：创建通用 Skills（代码审查方法论），配合专业 Subagents（前端审查员、后端审查员）
3. **轻量优先**：优先创建 Skills，只在需要复杂推理时创建 Subagents
4. **知识复用**：多个 Subagents 可以共享同一个 Skill 的方法论

### 2.2.4 Slash Commands（斜杠命令）

**定义**: 用户触发的快捷方式，存储在`.claude/commands/`目录中的Markdown模板。

**核心特性**:
- **快速调用**: 输入 `/command-name` 即可执行
- **参数支持**: 使用 `$ARGUMENTS` 占位符接收参数
- **命名空间**: 支持 `/namespace:command` 格式组织命令
- **作用域**: 可以是项目级（团队共享）或用户级（个人使用）

**基础命令结构**:

```markdown
# .claude/commands/code-review.md

请对当前的代码变更进行全面审查：

1. 运行 `git diff` 查看变更
2. 检查代码质量（可读性、性能、安全性）
3. 验证是否有测试覆盖
4. 检查是否符合项目约定（查看CLAUDE.md）
5. 提供具体的改进建议

以结构化格式输出审查结果。
```

使用: `/code-review`

**带参数的命令**:

```markdown
# .claude/commands/fix-issue.md

请修复GitHub Issue: $ARGUMENTS

执行步骤：
1. 使用 `gh issue view $ARGUMENTS` 获取Issue详情
2. 理解问题的根本原因
3. 设计解决方案
4. 实现修复（包括测试）
5. 运行测试确保修复有效
6. 创建commit（引用Issue编号）

最后询问是否需要创建Pull Request。
```

使用: `/fix-issue 123`

**命名空间组织**:

```
.claude/commands/
├── dev/
│   ├── refactor.md          → /dev:refactor
│   ├── optimize.md          → /dev:optimize
│   └── document.md          → /dev:document
├── test/
│   ├── generate-tests.md    → /test:generate-tests
│   ├── run-all.md           → /test:run-all
│   └── coverage.md          → /test:coverage
├── git/
│   ├── commit-smart.md      → /git:commit-smart
│   └── create-pr.md         → /git:create-pr
└── quick-start.md           → /quick-start
```

**流行的Commands集合**:

1. **hesreallyhim/awesome-claude-code**
   - `/commit-fast` - 自动化git提交
   - `/create-pr` - 简化PR创建
   - `/fix-github-issue` - 结构化问题修复

2. **ananddtyagi/claude-code-marketplace**
   - Update Claude.md - 自动更新项目约定
   - Ultrathink - 启动协调器代理
   - Bug Detective - 系统化调试

**最佳实践**:

1. **描述性命名**: 使用清晰的命令名（`generate-api-tests` 优于 `gat`）
2. **文档化**: 在命令文件开头说明用法和参数
3. **参数化**: 使用 `$ARGUMENTS` 提高灵活性
4. **版本控制**: 项目级命令签入Git，团队共享
5. **组织化**: 使用命名空间按功能分类

#### 2.2.4.1 完整命令范例：实现新功能的工作流

下面是一个生产级的自定义命令范例，展示如何创建一个完整的功能开发工作流命令。

```markdown
# .claude/commands/feature.md

---
description: 实现一个完整的新功能（从需求到测试）
usage: /feature <功能描述>
example: /feature 用户可以重置密码
---

# 🚀 Feature 开发工作流

请按照以下步骤实现新功能：**$ARGUMENTS**

## 第1步：需求分析和规划

1. **理解需求**
   - 分析功能描述："$ARGUMENTS"
   - 识别核心功能点和边缘情况
   - 查看 CLAUDE.md 了解项目架构和约定

2. **技术规划**
   - 确定需要修改/新增的文件
   - 识别依赖的现有模块
   - 设计 API 接口（如果需要）
   - 规划数据模型变更（如果需要）

3. **生成任务清单**
   创建一个 Markdown checklist，包括：
   - [ ] 后端实现（API/服务层）
   - [ ] 前端实现（UI组件）
   - [ ] 数据库迁移（如需要）
   - [ ] 单元测试
   - [ ] 集成测试
   - [ ] 文档更新

## 第2步：检查现有代码

运行以下命令了解项目结构：

\`\`\`bash
# 查看项目结构
tree -L 2 -I 'node_modules|.git|dist|build'

# 查找相关的现有功能（作为参考）
grep -r "类似功能关键词" src/ --include="*.{js,ts,jsx,tsx}"

# 检查当前分支状态
git status
git branch
\`\`\`

## 第3步：创建功能分支

\`\`\`bash
# 基于主分支创建新功能分支
git checkout main
git pull origin main
git checkout -b feature/$(echo "$ARGUMENTS" | tr ' ' '-' | tr '[:upper:]' '[:lower:]')
\`\`\`

## 第4步：后端实现

**如果需要后端支持**，执行以下步骤：

1. **数据模型**（如需要）
   - 创建/修改数据库模型文件
   - 生成数据库迁移脚本

2. **业务逻辑**
   - 创建服务层函数
   - 实现核心业务逻辑
   - 添加错误处理

3. **API 端点**（如需要）
   - 创建路由处理器
   - 添加输入验证
   - 实现授权检查
   - 添加 API 文档注释

**遵循项目规范**：
- 查看 CLAUDE.md 确认代码风格
- 使用项目现有的错误处理模式
- 遵循命名约定

## 第5步：前端实现

**如果需要前端支持**，执行以下步骤：

1. **组件创建**
   - 创建必要的 React/Vue 组件
   - 实现组件逻辑和状态管理
   - 添加 PropTypes 或 TypeScript 类型

2. **样式实现**
   - 使用项目的样式系统（CSS/SCSS/Tailwind等）
   - 确保响应式设计
   - 保持与现有UI的一致性

3. **API 集成**
   - 实现 API 调用逻辑
   - 添加加载状态和错误处理
   - 实现乐观更新（如适用）

## 第6步：测试生成

**调用 test-engineer Subagent 生成测试**：

> 使用 test-engineer subagent 为这个新功能生成完整的测试套件

测试应该包括：

1. **后端测试**
   - 单元测试（业务逻辑）
   - API 集成测试
   - 边缘情况测试

2. **前端测试**
   - 组件单元测试
   - 用户交互测试
   - 可访问性测试

3. **E2E 测试**（如果是关键功能）
   - 使用 Playwright/Cypress
   - 覆盖主要用户流程

## 第7步：运行测试和验证

\`\`\`bash
# 运行所有测试
npm test

# 如果有测试失败，分析原因并修复
# 重新运行测试直到全部通过

# 检查测试覆盖率
npm run test:coverage

# 运行 linter
npm run lint

# 类型检查（如果使用 TypeScript）
npm run type-check
\`\`\`

**如果测试失败**：
1. 分析失败原因
2. 修复代码或测试
3. 重新运行验证

## 第8步：代码审查

**调用 code-reviewer Subagent**：

> 使用 code-reviewer subagent 审查这次功能开发的所有代码变更

审查重点：
- 代码质量和可读性
- 性能问题
- 安全隐患
- 是否符合项目约定

**根据审查结果进行优化**。

## 第9步：文档更新

1. **更新 API 文档**（如适用）
   - 添加新端点到 docs/api.md
   - 更新 OpenAPI/Swagger 规范

2. **更新用户文档**（如适用）
   - 在 README.md 或 docs/ 中添加使用说明
   - 添加截图或示例

3. **更新 CHANGELOG.md**
   - 在 "Unreleased" 部分添加此功能

4. **更新 CLAUDE.md**（如果引入新模式）
   - 记录新的架构决策
   - 更新开发约定

## 第10步：提交代码

\`\`\`bash
# 查看所有变更
git status
git diff

# 添加所有相关文件
git add .

# 创建规范的 commit message
git commit -m "feat: $ARGUMENTS

- 实现后端 API
- 创建前端组件
- 添加完整测试覆盖
- 更新相关文档

Closes #ISSUE_NUMBER (如果关联 Issue)
"

# 推送到远程
git push -u origin $(git branch --show-current)
\`\`\`

## 第11步：创建 Pull Request

\`\`\`bash
# 使用 GitHub CLI 创建 PR
gh pr create \
  --title "feat: $ARGUMENTS" \
  --body "## 功能描述

$ARGUMENTS

## 实现内容

- [ ] 后端实现
- [ ] 前端实现
- [ ] 测试覆盖
- [ ] 文档更新

## 测试

- 所有单元测试通过 ✓
- 集成测试通过 ✓
- 手动测试通过 ✓

## 截图（如适用）

[添加截图]

## 相关 Issue

Closes #ISSUE_NUMBER
" \
  --draft
\`\`\`

## 第12步：总结

生成一个功能开发总结报告：

\`\`\`markdown
# 功能开发完成总结

## 功能
$ARGUMENTS

## 实现文件
- 后端：[列出文件]
- 前端：[列出文件]
- 测试：[列出文件]

## 测试覆盖率
- 单元测试：X%
- 集成测试：X%

## 代码审查结果
[总结审查要点]

## Pull Request
[PR链接]

## 下一步
- [ ] 等待代码审查
- [ ] 处理审查反馈
- [ ] 合并到主分支
\`\`\`

---

**注意事项**：

1. **暂停点**：在关键步骤后暂停，等待用户确认再继续
2. **错误处理**：遇到错误时停下来，询问用户如何处理
3. **选择性执行**：询问用户是否需要跳过某些步骤（如已有后端实现）
4. **资源引用**：始终参考 CLAUDE.md 确保遵循项目约定
```

**使用示例**：

```bash
# 基础使用
/feature 用户可以重置密码

# 复杂功能
/feature 添加实时协作编辑功能，支持多用户同时编辑

# 特定模块
/feature 在购物车页面添加优惠券功能
```

**此命令的优势**：

1. ✅ **完整流程**：从需求分析到PR创建的全流程
2. ✅ **质量保证**：内置代码审查和测试验证
3. ✅ **最佳实践**：遵循Git工作流和代码规范
4. ✅ **灵活性**：支持前后端分离、全栈等多种场景
5. ✅ **协同工作**：集成 Subagents（test-engineer、code-reviewer）
6. ✅ **可追溯**：完整的文档和提交记录

**团队定制建议**：

你可以根据团队实际情况修改此命令：

- 调整步骤顺序（如 TDD 团队可能先写测试）
- 添加团队特定的检查（如设计审查、安全扫描）
- 集成团队工具（Jira、Notion、Slack 通知等）
- 修改 commit message 格式（符合团队约定）

### 2.2.5 Hooks（钩子）

**定义**: 生命周期事件触发器，可在特定事件发生时自动执行shell脚本。

**监听的事件**:
- Main Agent工具调用
- Subagent启动/结束
- 用户提交prompt
- 会话开始/结束

**使用场景**:

```bash
# .claude/hooks/pre-commit.sh
# 在Main Agent执行git commit前自动运行

#!/bin/bash
echo "运行pre-commit检查..."

# 运行linter
npm run lint
if [ $? -ne 0 ]; then
    echo "Linting失败，阻止commit"
    exit 1
fi

# 运行测试
npm test
if [ $? -ne 0 ]; then
    echo "测试失败，阻止commit"
    exit 1
fi

echo "所有检查通过 ✓"
exit 0
```

**Hook配置**:

```json
// .claude/config.json
{
  "hooks": {
    "user-prompt-submit": ".claude/hooks/analyze-prompt.sh",
    "before-tool-use": {
      "Write": ".claude/hooks/check-file-permissions.sh",
      "Bash": ".claude/hooks/sandbox-check.sh"
    }
  }
}
```

**实际应用：TDD强制执行**

```bash
# .claude/hooks/enforce-tdd.sh
# 阻止没有测试的代码提交

#!/bin/bash

# 检查是否有新的源代码文件
new_files=$(git diff --cached --name-only --diff-filter=A | grep -E '\.(js|ts|py)$' | grep -v test)

if [ -n "$new_files" ]; then
    echo "检测到新的源代码文件："
    echo "$new_files"
    
    # 检查是否有对应的测试文件
    missing_tests=false
    for file in $new_files; do
        test_file=$(echo "$file" | sed 's/\.js$/.test.js/' | sed 's/\.ts$/.test.ts/' | sed 's/\.py$/_test.py/')
        if [ ! -f "$test_file" ]; then
            echo "❌ 缺少测试文件: $test_file"
            missing_tests=true
        fi
    done
    
    if [ "$missing_tests" = true ]; then
        echo ""
        echo "⚠️  TDD违规：所有新代码必须有对应的测试文件"
        exit 1
    fi
fi

echo "✓ TDD检查通过"
exit 0
```

### 2.2.6 MCP (Model Context Protocol)

**定义**: 标准化的JSON-RPC通信协议，让Claude Code连接外部系统和工具。

**MCP提供三种资源类型**:
1. **Tools**: Claude可以调用的函数（如查询数据库、调用API）
2. **Resources**: Claude可以读取的数据源（如文件系统、数据库）
3. **Prompts**: 预定义的prompt模板

**MCP架构**:

```
┌─────────────────┐
│  Claude Code    │
│   (Client)      │
└────────┬────────┘
         │ JSON-RPC
         │ (stdio/HTTP)
         │
    ┌────▼──────────────────────────────┐
    │  MCP Server                       │
    │  ├─ Tools (github operations)     │
    │  ├─ Resources (repo files)        │
    │  └─ Prompts (PR template)         │
    └───────────────────────────────────┘
```

**配置MCP Server**:

```json
// ~/.claude.json (用户级，全局可用)
{
  "mcpServers": {
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "ghp_xxxxx"
      }
    },
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    }
  }
}
```

```json
// .mcp.json (项目级，团队共享)
{
  "mcpServers": {
    "linear": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-linear"],
      "env": {
        "LINEAR_API_KEY": "${LINEAR_API_KEY}"  // 从环境变量读取
      }
    }
  }
}
```

**三层作用域**:

| 作用域 | 配置文件 | 优先级 | 使用场景 |
|-------|---------|-------|---------|
| **User** | `~/.claude.json` | 最低 | 个人工具（GitHub token, API keys） |
| **Project** | `.mcp.json` | 中 | 团队共享（项目特定MCP） |
| **Local** | `.mcp.local.json` | 最高 | 本地开发（覆盖其他配置，不签入Git） |

**热门MCP Servers**:

1. **开发工具类**
   - **github**: 管理PR、issues、CI/CD
   - **context7**: 查询开发文档和API参考
   - **filesystem**: 文件系统操作

2. **自动化测试类** ⭐重点
   - **ai-testing-mcp**: AI驱动的测试生成
     ```bash
     npm install -g ai-testing-mcp
     ```
     功能：
     - 自动检测测试框架（Jest, Vitest, Pytest）
     - 生成单元/集成/E2E测试
     - 智能结果分析和修复建议
   
   - **playwright-mcp**: 浏览器自动化
     ```bash
     npm install -g @modelcontextprotocol/server-playwright
     ```
     功能：
     - Web应用测试
     - 使用可访问性树（而非截图）
     - 生成可复用测试代码

   - **claude-code-mcp**: 代码工具集
     ```bash
     npm install -g claude-code-mcp
     ```
     工具：
     - explain_code - 代码解释
     - review_code - 代码审查
     - fix_code - 自动修复
     - test_code - 测试生成

3. **项目管理类**
   - **linear**: 项目管理（issues, sprints）
   - **atlassian-remote**: Jira和Confluence集成
   - **airtable**: 数据库CRUD操作

**MCP管理命令**:

```bash
# 列出所有MCP服务器
claude mcp list

# 添加新的MCP服务器
claude mcp add github --scope user
claude mcp add linear --scope project

# 移除MCP服务器
claude mcp remove github

# 查看MCP服务器详情
claude mcp get github

# 调试MCP
claude --mcp-debug
MCP_TIMEOUT=10000 claude  # 设置启动超时
```

**MCP开发**:

快速创建自定义MCP服务器：

```bash
# Python
pip install mcp[cli]

# TypeScript
npm install @modelcontextprotocol/sdk
```

简单示例（天气服务器）：

```typescript
import { McpServer } from '@modelcontextprotocol/sdk';

const server = new McpServer({
  name: 'weather-server',
  version: '1.0.0',
});

server.tool({
  name: 'get_weather',
  description: '获取指定城市的天气',
  parameters: {
    city: { type: 'string', description: '城市名称' }
  },
  handler: async ({ city }) => {
    // 调用天气API
    const weather = await fetchWeather(city);
    return { temperature: weather.temp, condition: weather.condition };
  }
});

server.listen();
```

### 2.2.7 Plugins（插件）

**定义**: 轻量级打包机制，可以包含Subagents + Commands + Skills + Hooks + MCP的组合。

**Plugin结构**:

```
my-awesome-plugin/
├── .claude-plugin/
│   └── plugin.json                    # 插件清单（必需）
├── agents/
│   ├── main-agent.md                  # 主代理（必需）
│   ├── code-reviewer.md               # 额外代理
│   └── test-generator.md
├── commands/
│   ├── review.md                      # /review
│   └── test.md                        # /test
├── skills/
│   └── tdd-enforcer/
│       └── SKILL.md
├── hooks/
│   └── pre-commit.sh
├── mcp/
│   └── config.json                    # MCP服务器配置
├── examples/                          # 使用示例
│   └── quickstart.md
├── README.md                          # 插件文档
└── LICENSE
```

**plugin.json示例**:

```json
{
  "name": "tdd-workflow",
  "version": "1.0.0",
  "description": "测试驱动开发工作流插件",
  "author": "your-name",
  "main_agent": "agents/main-agent.md",
  "agents": [
    "agents/code-reviewer.md",
    "agents/test-generator.md"
  ],
  "commands": [
    "commands/review.md",
    "commands/test.md"
  ],
  "skills": [
    "skills/tdd-enforcer"
  ],
  "hooks": {
    "pre-commit": "hooks/pre-commit.sh"
  },
  "mcp": "mcp/config.json",
  "dependencies": {
    "ai-testing-mcp": "^1.0.0"
  }
}
```

**插件市场**:

1. **jeremylongshore/claude-code-plugins-plus** ⭐⭐⭐⭐⭐
   - 243个插件（175个带Agent Skills）
   - 100%符合Anthropic 2025 Skills模式
   - 网站: https://claudecodeplugins.io/
   - 安装：
     ```bash
     /plugin marketplace add jeremylongshore/claude-code-plugins-plus
     /plugin install devops-automation-pack@claude-code-plugins-plus
     ```

2. **Claude Code 插件市场**
   - 网站: https://claudecodemarketplace.com/
   - 数百个插件，按类别浏览

3. **EveryInc/every-marketplace**
   - 专注复合工程（Compounding Engineering）
   - 核心插件: compounding-engineering
   - 17个专业代理 + 多个命令

**插件使用命令**:

```bash
# 添加市场
/plugin marketplace add <org>/<repo>

# 浏览插件
/plugin

# 安装插件
/plugin install <plugin-name>@<marketplace-name>

# 启用/禁用插件
/plugin enable <plugin-name>@<marketplace-name>
/plugin disable <plugin-name>@<marketplace-name>

# 卸载插件
/plugin uninstall <plugin-name>@<marketplace-name>

# 市场管理
/plugin marketplace list
/plugin marketplace update <marketplace-name>
/plugin marketplace remove <marketplace-name>
```

### 2.2.8 CLAUDE.md（项目记忆）

**定义**: 项目级别的配置文件，记录项目约定、技术栈、常用命令等信息。

**作用**:
- Main Agent和Subagents会读取并遵循CLAUDE.md中的指令
- 确保AI的行为符合项目约定
- 减少重复解释项目细节的需要

**层级结构**:

```
~/.claude/CLAUDE.md              # 全局配置（最低优先级）
├── project/CLAUDE.md            # 项目级配置
│   ├── src/CLAUDE.md           # 目录级配置（最高优先级）
```

**推荐内容**:

```markdown
# 项目记忆 - MyApp

## 项目概述
- 类型：全栈Web应用
- 目标：用户管理系统
- 技术栈：React + Express + PostgreSQL

## 技术约定

### 前端
- 框架：React 18 + TypeScript
- 状态管理：Zustand（位于 src/stores/）
- 样式：Tailwind CSS
- 路由：React Router v6
- 构建：Vite

### 后端
- 框架：Express.js + TypeScript
- 数据库：PostgreSQL + Prisma ORM
- 认证：JWT tokens
- API：RESTful（遵循 /api/v1/resource 格式）

## 代码风格

### 必须遵守
- 使用ES模块（`import/export`），不使用CommonJS
- 所有组件必须是函数组件（不使用Class组件）
- 每个新组件必须有对应的测试文件
- 测试使用React Testing Library + Jest
- 函数优先：使用小型、可测试、可组合的函数

### 命名约定
- 组件：PascalCase（`UserProfile.tsx`）
- 工具函数：camelCase（`calculateTotal.ts`）
- 常量：UPPER_SNAKE_CASE（`API_BASE_URL`）
- 测试文件：`*.test.tsx` 或 `*.spec.tsx`

## 文件结构
```
src/
├── components/        # React组件
│   ├── common/       # 可复用组件
│   └── pages/        # 页面组件
├── stores/           # Zustand stores
├── services/         # API调用
├── utils/            # 工具函数
├── hooks/            # 自定义hooks
├── types/            # TypeScript类型
└── tests/            # 测试工具
```

## 常用命令
- 开发：`npm run dev`
- 构建：`npm run build`
- 测试：`npm test`
- 测试（watch模式）：`npm test -- --watch`
- Linting：`npm run lint`
- 类型检查：`npm run type-check`

## Git约定
- Commit格式：`<type>(<scope>): <message>`
- 类型：feat, fix, docs, style, refactor, test, chore
- 示例：`feat(auth): add JWT token refresh`

## API约定
- Base URL：`http://localhost:3000/api/v1`
- 认证：Bearer token在Authorization header
- 错误响应格式：
  ```json
  {
    "error": {
      "code": "VALIDATION_ERROR",
      "message": "User friendly message",
      "details": {}
    }
  }
  ```

## 实施最佳实践

### 编码前
- 必须：询问澄清问题
- 应该：起草并确认方法

### 编码时
- 必须：遵循TDD（先写测试）
- 必须：使用现有领域词汇命名
- 不应：引入Class（除非绝对必要）
- 应该：优先使用简单、可组合、可测试的函数
- 应该：每个函数单一职责

### 编码后
- 必须：运行所有测试
- 必须：运行linter
- 应该：运行类型检查
- 应该：审查自己的代码

## 禁止事项
- ❌ 不要修改 `prisma/schema.prisma` 而不生成迁移
- ❌ 不要直接修改 node_modules/
- ❌ 不要提交 .env 文件
- ❌ 不要使用 `any` 类型（TypeScript）
- ❌ 不要跳过测试

## 特殊注意事项
- 数据库迁移：先运行 `npx prisma migrate dev --name <migration_name>`
- 添加依赖：使用 `npm install` 并提交 package-lock.json
- 环境变量：在 `.env.example` 中添加示例，不提交 `.env`
```

**使用效果**:

有了CLAUDE.md后：

```
# 没有CLAUDE.md
> "添加一个用户列表组件"
→ Claude可能生成Class组件，使用Redux，不符合项目约定

# 有CLAUDE.md
> "添加一个用户列表组件"
→ Claude生成：
  - Function组件（符合约定✓）
  - 使用Zustand store（符合约定✓）
  - 包含测试文件（符合约定✓）
  - 使用Tailwind样式（符合约定✓）
```

---

## 2.3 模块协同工作示例

让我们通过一个完整的场景来看这些模块如何协同工作：

### 场景：实现用户认证功能

```
用户输入：
> "实现用户认证功能，包括注册、登录、JWT token、密码重置"

┌──────────────────────────────────────────────────────────┐
│ 1. Main Agent 启动                                        │
│    - 读取 CLAUDE.md，了解项目技术栈（Express + JWT）      │
│    - 分析需求，制定执行计划                                │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 2. 激活 Skills                                            │
│    - 检测到需要安全性相关工作                              │
│    - 自动激活 "security-best-practices" skill             │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 3. 调用 MCP (GitHub)                                      │
│    - 使用 github MCP 检查是否已有相关Issue               │
│    - 创建tracking issue: "Implement User Authentication"  │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 4. Main Agent 实施                                        │
│    ├─ 创建 User.model.js（密码哈希字段）                  │
│    ├─ 创建 auth.controller.js（注册/登录逻辑）            │
│    ├─ 创建 auth.middleware.js（JWT验证）                 │
│    ├─ 更新 routes.js（新路由）                           │
│    └─ 创建 auth.test.js（测试）                          │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 5. Hook触发（pre-commit）                                 │
│    - 检测到将要commit                                     │
│    - 运行 .claude/hooks/pre-commit.sh                     │
│    - 执行 npm test                                        │
│    - 测试失败 ❌                                          │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 6. 调用 Subagent (test-fixer)                            │
│    - Main Agent察觉测试失败                               │
│    - 调用 test-fixer subagent                            │
│    - Subagent分析错误，修复测试                           │
│    - 重新运行测试，通过 ✓                                 │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 7. 调用 Subagent (security-auditor)                      │
│    - Main Agent主动调用安全审查                           │
│    - security-auditor审查代码                            │
│    - 发现：密码哈希轮次偏低 ⚠️                            │
│    - 建议：将bcrypt rounds从10提升到12                    │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 8. Main Agent修复问题                                     │
│    - 更新bcrypt配置：rounds = 12                          │
│    - 重新运行安全审查，通过 ✓                             │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 9. 触发 Slash Command (/git:commit-smart)                │
│    - Main Agent或用户调用命令                             │
│    - 自动生成commit消息：                                 │
│      "feat(auth): implement user authentication           │
│       - Add User model with password hashing              │
│       - Implement register/login endpoints                │
│       - Add JWT middleware                                │
│       - Include comprehensive tests (95% coverage)        │
│       - Security reviewed and approved"                   │
│    - 创建commit ✓                                         │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 10. Hook触发（post-commit）                               │
│     - post-commit.sh 检测到新commit                       │
│     - Hook 自动执行 PR 创建流程                           │
│     - 使用GitHub MCP调用 create_pull_request              │
│     - PR描述自动生成（基于commit消息）                     │
└──────────────────────────────────────────────────────────┘
                    ↓
┌──────────────────────────────────────────────────────────┐
│ 11. 完成                                                  │
│     ✓ 用户认证功能已实现                                  │
│     ✓ 所有测试通过（95%覆盖率）                           │
│     ✓ 安全审查通过                                        │
│     ✓ PR已创建并等待审查                                  │
│     ✓ Issue已更新链接到PR                                 │
└──────────────────────────────────────────────────────────┘

总用时：约8-12分钟
人工操作：1次（最初的需求描述）
自动完成的步骤：20+
```

---

## 2.4 顶级开源资源汇总

基于社区研究，以下是最值得安装的Claude Code扩展资源：

### 2.4.1 综合集合（推荐优先安装）

1. **davepoon/claude-code-subagents-collection** ⭐⭐⭐⭐⭐
   - GitHub: https://github.com/davepoon/claude-code-subagents-collection
   - 内容：43+ subagents + 39+ slash commands
   - 安装：
     ```bash
     git clone https://github.com/davepoon/claude-code-subagents-collection.git
     cd claude-code-subagents-collection
     find subagents -name "*.md" -exec cp {} ~/.claude/agents/ \;
     find commands -name "*.md" -exec cp {} ~/.claude/commands/ \;
     ```

2. **wshobson/agents** ⭐⭐⭐⭐⭐
   - GitHub: https://github.com/wshobson/agents
   - 内容：85个专业代理 + 15个编排器 + 47个技能 + 63个插件
   - 规模：企业级，经过精细优化

3. **hesreallyhim/awesome-claude-code** ⭐⭐⭐⭐
   - GitHub: https://github.com/hesreallyhim/awesome-claude-code
   - 内容：精选commands + CLAUDE.md示例 + CLI工具列表

### 2.4.2 MCP Servers（按类别）

**测试自动化**（推荐配置）：
```json
{
  "mcpServers": {
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    },
    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-playwright"]
    }
  }
}
```

**开发工具**（推荐配置）：
```json
{
  "mcpServers": {
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": {
        "GITHUB_TOKEN": "ghp_xxxxx"
      }
    },
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    }
  }
}
```

### 2.4.3 快速开始套装

**最小配置（适合个人开发者）**:
```bash
# 1. 安装基础subagents
git clone https://github.com/davepoon/claude-code-subagents-collection.git
cp claude-code-subagents-collection/subagents/*.md ~/.claude/agents/

# 2. 配置MCP（测试+文档）
cat > ~/.claude.json << 'EOF'
{
  "mcpServers": {
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    },
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    }
  }
}
EOF

# 3. 创建项目CLAUDE.md（根据项目调整）
cat > CLAUDE.md << 'EOF'
# 项目约定

## 技术栈
- [列出你的技术栈]

## 代码风格
- [列出你的代码风格约定]

## 常用命令
- 测试: [你的测试命令]
- 构建: [你的构建命令]
EOF
```

**完整配置（适合团队）**:
```bash
# 1. 安装wshobson的agents集合
git clone https://github.com/wshobson/agents.git ~/.claude/wshobson-agents

# 2. 添加插件市场
/plugin marketplace add jeremylongshore/claude-code-plugins-plus

# 3. 安装必要插件
/plugin install devops-automation-pack@claude-code-plugins-plus

# 4. 配置完整MCP栈
cat > ~/.claude.json << 'EOF'
{
  "mcpServers": {
    "github": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "env": { "GITHUB_TOKEN": "${GITHUB_TOKEN}" }
    },
    "linear": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-linear"],
      "env": { "LINEAR_API_KEY": "${LINEAR_API_KEY}" }
    },
    "ai-testing": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "ai-testing-mcp"]
    },
    "playwright": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-playwright"]
    },
    "context7": {
      "type": "stdio",
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-context7"]
    }
  }
}
EOF

# 5. 创建团队级CLAUDE.md模板
# （根据团队具体情况编写）
```

---

## 2.5 核心要点总结

### 模块关系理解

1. **Main Agent**: 中央协调者，管理所有其他模块
2. **Subagents**: 专业工人，处理特定任务
3. **Skills**: 自动激活的能力，无需显式调用
4. **Commands**: 用户触发的快捷方式
5. **Hooks**: 自动化守护者，确保流程合规
6. **MCP**: 外部世界的桥梁，连接各种系统
7. **Plugins**: 打包分发的集合，方便共享
8. **CLAUDE.md**: 项目记忆，指导AI行为

### 配置优先级

```
Local Config (.mcp.local.json, not in git)
    ↓
Project Config (.mcp.json, src/CLAUDE.md, in git)
    ↓
User Config (~/.claude.json, ~/.claude/CLAUDE.md)
```

### 开发建议

1. **从小开始**: 先安装基础的subagents和commands
2. **按需添加**: 发现重复任务时再添加自动化
3. **团队共享**: 将有价值的配置签入Git
4. **文档化**: 每个自定义模块都应有清晰的说明
5. **定期清理**: 移除不再使用的模块，保持精简

---

下一章，我们将深入分析BMad框架，了解如何通过AI驱动的敏捷开发方法，实现从idea到production的完整自动化工作流。

---
