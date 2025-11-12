# AI 编程工具完全指南 🚀

> **Claude Code、Codex、Gemini CLI 与现代 AI 开发工作流**
>
> 最后更新：2025年11月12日

---

## 📖 目录

### 第一部分：理论与对比
1. [CLI工具 vs IDE插件：AI编程工具的演进](#第一章cli工具-vs-ide插件ai编程工具的演进)
2. [Claude Code 模块系统深度解析](#第二章claude-code-模块系统深度解析)

### 第二部分：框架与方法论
3. [BMad 框架：AI驱动的敏捷开发](#第三章bmad-框架ai驱动的敏捷开发)
4. [GitHub Spec Kit：规格驱动开发](#第四章github-spec-kit规格驱动开发)

### 第三部分：实战与定制
5. [团队定制化流程：从脚手架到部署](#第五章团队定制化流程从脚手架到部署)
6. [OpenAI Codex 深度对比](#第六章openai-codex-深度对比)
7. [Google Gemini CLI 工具分析](#第七章google-gemini-cli-工具分析)

### 第四部分：高级实践
8. [多工具协同：构建高效AI开发工具链](#第八章多工具协同构建高效ai开发工具链)
9. [云端自动化：全天候AI编程实践](#第九章云端自动化全天候ai编程实践)

### 第五部分：资源大全
10. [Claude Code 资源大全](#第十章claude-code-资源大全)
11. [快速参考与最佳实践](#第十一章快速参考与最佳实践)

---

# 第一章：CLI工具 vs IDE插件：AI编程工具的演进

## 1.1 CLI工具崛起的背景与逻辑

### 为什么CLI工具正在赶超IDE插件？

在过去两年中，我们见证了一个有趣的现象：**基于CLI的AI编程工具（Claude Code、Codex、Gemini CLI）的流行度和影响力，正在超越甚至赶超专为AI编程定制的IDE（Cursor、Trae）以及传统的IDE插件（GitHub Copilot、Codeium）**。

这一趋势背后有几个关键因素：

#### 1.1.1 模型能力的决定性优势

**直接访问最强模型 vs 二道贩子**

CLI工具通常由AI公司自己提供（Anthropic的Claude Code、OpenAI的Codex、Google的Gemini CLI），这意味着：

- ✅ **直接访问最新最强的模型**
  - Claude Code使用Claude 3.5 Sonnet/4
  - Codex使用GPT-5 High
  - Gemini CLI使用Gemini 2.5 Pro

- ❌ **IDE插件通常滞后一个版本或使用受限版本**
  - Cursor使用的是Claude API（可能不是最新版本）
  - GitHub Copilot使用的是Codex的简化版本
  - 第三方插件更是"二道贩子的二道贩子"

**上下文窗口的巨大差异**

| 工具类型 | 典型上下文窗口 | 影响 |
|---------|-------------|------|
| **CLI工具** | 200k - 1M+ tokens | 可以加载整个代码库到上下文 |
| **IDE插件** | 8k - 32k tokens | 只能处理当前文件和有限的相关文件 |

这个差异是革命性的：

```bash
# Claude Code 可以做到
"分析整个代码库，找出所有使用过时API的地方并重构"
→ 扫描100+文件，理解架构，批量重构

# IDE插件只能做到
"重构当前文件中的这个函数"
→ 单文件操作，缺乏全局视野
```

#### 1.1.2 真正的自主能力

**多文件操作与大规模重构**

CLI工具能够：
- 同时修改数十个文件
- 运行测试并根据结果自动修复
- 执行复杂的git操作（branch、commit、PR）
- 与外部系统交互（数据库、API、云服务）

IDE插件受限于：
- 主要是单文件编辑和代码补全
- 需要频繁的人工确认
- 有限的系统集成能力

**真实案例对比：添加用户认证功能**

```
=== IDE插件（Cursor/Copilot）工作流 ===
1. 开发者：在User.model.js中添加密码字段
   → AI补全代码
2. 开发者：切换到auth.controller.js
   → AI补全登录逻辑
3. 开发者：切换到routes.js
   → AI补全路由
4. 开发者：手动运行测试
5. 开发者：发现bug，手动修复
6. 开发者：手动创建PR
总计：30-60分钟，10+次人工操作

=== CLI工具（Claude Code）工作流 ===
> "添加用户认证功能，包括注册、登录、JWT token、密码哈希"

Claude Code自动执行：
1. 分析现有代码架构
2. 修改 User.model.js（添加密码字段和方法）
3. 创建 auth.controller.js（注册/登录逻辑）
4. 更新 routes.js（新路由）
5. 创建 auth.middleware.js（JWT验证）
6. 添加测试文件
7. 运行测试，发现2个问题
8. 自动修复问题
9. 再次运行测试，通过
10. 创建git commit和PR
总计：5-10分钟，1次人工操作（最后审查）
```

#### 1.1.3 CI/CD与自动化集成

CLI工具天生适合自动化：

```yaml
# GitHub Actions 中使用 Claude Code
- name: AI Code Review
  run: |
    claude code-review --pr ${{ github.event.pull_request.number }}

- name: AI Refactor Legacy Code
  run: |
    claude "重构所有使用jQuery的代码为现代React" --auto-commit
```

IDE插件无法做到这一点，因为它们依赖GUI交互。

#### 1.1.4 成本模型的灵活性

| 工具类型 | 计费模式 | 月成本 | 适用场景 |
|---------|---------|-------|---------|
| **Claude Code** | 按使用量 | $17-$100 | 灵活，适合各种规模 |
| **Codex** | 与ChatGPT绑定 | $20-$200 | 轻度到重度使用 |
| **Gemini CLI** | 免费层丰富 | $0-$? | 预算有限的团队 |
| **Cursor** | 固定订阅 | $20-$200/月 | 需要IDE集成 |
| **Copilot** | 固定订阅 | $10-$19/月 | 代码补全为主 |

---

## 1.2 工作流范式的转变

### 从 Copilot 补全模式到 Spec-Driven Development

AI编程工具经历了三个发展阶段：

### 阶段1: 代码补全模式（2021-2022）

**代表工具**: GitHub Copilot, TabNine, Codeium

**工作模式**:
```
开发者编写代码 → AI预测下一行/代码块 → 开发者接受/拒绝 → 继续编写
```

**特点**:
- 人类主导：开发者仍然是主要的代码编写者
- AI辅助：AI只是"智能自动补全"
- 局部智能：AI只关注当前光标位置
- 增量效率：提升10-20%的编码速度

**代表性场景**:
```javascript
// 开发者输入
function calculateTax(

// Copilot补全
function calculateTax(income, taxRate) {
  const tax = income * taxRate;
  return tax;
}
```

### 阶段2: Vibe Coding 模式（2023-2024）

**代表工具**: Cursor with AI, ChatGPT编程, Claude.ai编程

**工作模式**:
```
开发者描述需求 → AI生成完整代码 → 开发者审查调整 → 迭代优化
```

**特点**:
- AI主导：AI成为主要的代码生成者
- 人类审查：开发者变成审查者和指导者
- 全局理解：AI理解整个功能的需求
- 跨越式效率：可提升50-200%的开发速度

**问题**:
- ⚠️ **缺乏结构**：没有清晰的规划阶段
- ⚠️ **脆弱的代码**：快速生成但可能不符合架构
- ⚠️ **技术债累积**："能跑就行"的代码越来越多
- ⚠️ **难以维护**：几周后连AI都理解不了自己生成的代码

**典型问题场景**:
```
第1天：用AI快速生成用户管理模块 ✓
第3天：添加权限管理，代码开始混乱 ⚠️
第7天：需要重构权限逻辑，但代码太乱难以理解 ❌
第14天：放弃重构，从头重写 💥
```

### 阶段3: Spec-Driven Development 模式（2025+）

**代表工具**: GitHub Spec Kit, BMad Method, Claude Code with Planning

**工作模式**:
```
规格说明 → 技术规划 → 任务分解 → AI实现 → 人类审查 → 测试验证
```

**核心理念**:
> "意图是真理的源泉，代码只是意图的实现"

**特点**:
- 📋 **规格先行**：从需求和规格开始，而不是直接写代码
- 🏗️ **结构化开发**：清晰的阶段划分（Specify → Plan → Tasks → Implement）
- 🔄 **可追溯性**：从需求到代码的完整链路
- 🎯 **质量内建**：每个阶段都有验证检查点
- 🚀 **持续效率**：既快又可维护

**完整工作流示例**:

```markdown
=== 第1阶段：Specify（规格定义）===
需求：用户认证系统
- 支持邮箱/密码注册登录
- JWT token机制
- 密码强度验证
- 记住我功能
- 密码重置功能

=== 第2阶段：Plan（技术规划）===
技术方案：
- 后端：Node.js + Express
- 数据库：PostgreSQL + bcrypt
- Token：JWT（15分钟访问token + 7天刷新token）
- 邮件：SendGrid
- 测试：Jest + Supertest

架构设计：
- User Model（id, email, passwordHash, createdAt）
- Auth Controller（register, login, refresh, resetPassword）
- Auth Middleware（verifyToken）
- Routes（/auth/register, /auth/login, /auth/refresh, /auth/reset）

=== 第3阶段：Tasks（任务分解）===
1. [ ] 创建User数据库模型和迁移
2. [ ] 实现密码哈希工具函数
3. [ ] 实现JWT工具函数（generate, verify）
4. [ ] 实现注册接口（POST /auth/register）
5. [ ] 实现登录接口（POST /auth/login）
6. [ ] 实现token刷新接口（POST /auth/refresh）
7. [ ] 实现密码重置接口（POST /auth/reset）
8. [ ] 创建auth中间件（verifyToken）
9. [ ] 编写单元测试（覆盖率>80%）
10. [ ] 编写集成测试
11. [ ] 编写API文档
12. [ ] 安全审查（SQL注入、XSS、CSRF检查）

=== 第4阶段：Implement（实现）===
Claude Code 自动执行上述任务：
✓ Task 1: 创建User模型
✓ Task 2: 实现bcrypt哈希
✓ Task 3: 实现JWT工具
... (AI逐个完成任务，每个任务都包含测试)

=== 第5阶段：Verify（验证）===
✓ 所有单元测试通过（87%覆盖率）
✓ 集成测试通过
✓ 安全扫描无critical issues
✓ 代码审查通过
```

**Spec-Driven vs Vibe Coding 对比**:

| 维度 | Vibe Coding | Spec-Driven |
|------|------------|-------------|
| **速度** | 初期快，后期慢（重构） | 初期慢，后期快（少重构） |
| **代码质量** | 不稳定，取决于prompt | 稳定，结构清晰 |
| **可维护性** | 差，几周后难以理解 | 好，文档化明确 |
| **技术债** | 快速累积 | 可控 |
| **团队协作** | 困难，缺乏文档 | 容易，规格清晰 |
| **适用场景** | 原型、实验、一次性脚本 | 生产系统、团队项目 |

---

## 1.3 配对使用：最佳实践

虽然CLI工具在很多方面超越IDE插件，但最佳实践是**配对使用**：

### 推荐组合1: Cursor + Claude Code

```
┌─────────────────────────────────────────────┐
│  Cursor (IDE插件)                            │
│  ├─ 日常编码和快速编辑                        │
│  ├─ 代码导航和文件跳转                        │
│  ├─ 实时代码补全                             │
│  └─ 单文件重构                               │
│                                             │
│  Claude Code (CLI)                          │
│  ├─ 大规模重构（10+文件）                     │
│  ├─ 自动化代码审查                           │
│  ├─ CI/CD集成                               │
│  ├─ 复杂功能的端到端实现                      │
│  └─ 并行任务执行                             │
└─────────────────────────────────────────────┘
```

**实际工作流**:

```bash
# 场景1：添加新功能
# 1. 使用 Claude Code 完成主要实现
$ claude "实现用户认证功能，包括JWT、密码哈希、测试"
→ AI生成所有必要文件和测试

# 2. 使用 Cursor 进行微调
# 在Cursor中打开生成的文件
# 使用AI辅助调整UI细节、样式等
# 利用Cursor的实时预览快速迭代

# 场景2：代码审查
# 1. 使用 Claude Code 自动审查
$ claude code-review --pr 123
→ AI识别潜在问题、性能瓶颈、安全隐患

# 2. 使用 Cursor 修复简单问题
# 在Cursor中导航到问题代码
# 使用AI辅助修复

# 场景3：重构遗留代码
# 1. 使用 Claude Code 大规模重构
$ claude "将所有Class组件重构为Function组件"
→ AI批量重构20+文件

# 2. 使用 Cursor 验证和微调
# 在Cursor中检查重构结果
# 快速调整边缘情况
```

### 推荐组合2: GitHub Copilot + Codex

```
┌─────────────────────────────────────────────┐
│  GitHub Copilot (IDE插件)                    │
│  ├─ 函数和代码块补全                          │
│  ├─ 文档和注释生成                           │
│  └─ 测试代码生成                             │
│                                             │
│  Codex (CLI)                                │
│  ├─ 快速原型开发                             │
│  ├─ 批量代码生成                             │
│  ├─ 云端异步任务                             │
│  └─ GitHub Actions集成                      │
└─────────────────────────────────────────────┘
```

### 推荐组合3: VSCode + Gemini CLI（预算有限团队）

```
┌─────────────────────────────────────────────┐
│  VSCode (纯IDE，无AI插件)                    │
│  ├─ 代码编辑和导航                           │
│  └─ Git集成                                 │
│                                             │
│  Gemini CLI (免费!)                         │
│  ├─ 代码生成和重构                           │
│  ├─ 代码审查和分析                           │
│  ├─ 文档生成                                │
│  └─ 问题排查                                │
└─────────────────────────────────────────────┘
```

---

## 1.4 选择指南

### 根据团队规模选择

| 团队规模 | 推荐工具组合 | 月成本预估 | 原因 |
|---------|------------|----------|------|
| **个人开发者** | Gemini CLI + VSCode | $0 | 免费，性能足够 |
| **小团队 (2-5人)** | Claude Code + Cursor | $100-500 | 平衡质量和成本 |
| **中型团队 (6-20人)** | Claude Code + Copilot | $300-2000 | 标准化工作流 |
| **大型团队 (20+人)** | BMad + Claude Code + Copilot | $1000+ | 全流程管理 |

### 根据项目类型选择

| 项目类型 | 推荐主力工具 | 辅助工具 | 原因 |
|---------|------------|---------|------|
| **原型/MVP** | Codex或Cursor | Copilot | 速度优先 |
| **生产系统** | Claude Code + Spec Kit | Cursor | 质量优先 |
| **开源项目** | Gemini CLI | GitHub Copilot | 成本优先 |
| **企业级应用** | BMad + Claude Code | Copilot | 合规和流程 |
| **数据密集** | Claude Code（大上下文） | - | 需要分析大量数据 |

### 根据任务类型选择

| 任务类型 | 最佳工具 | 次选工具 |
|---------|---------|---------|
| **代码补全** | Copilot | Cursor AI |
| **单文件编辑** | Cursor | Claude Code |
| **多文件重构** | Claude Code | - |
| **代码审查** | Claude Code | Codex |
| **测试生成** | Claude Code + ai-testing-mcp | Copilot |
| **文档生成** | Claude Code | Gemini CLI |
| **Bug修复** | Claude Code | Cursor |
| **架构设计** | Claude Code（手动） | BMad（自动） |
| **CI/CD集成** | Claude Code | Codex |

---

## 1.5 核心要点总结

### CLI工具的革命性优势

1. **模型优势**：直接访问最强模型，200k+ tokens上下文
2. **自主能力**：多文件操作，复杂工作流，系统集成
3. **自动化**：CI/CD集成，全天候运行
4. **成本灵活**：按需付费，适合各种规模

### 工作流演进

1. **Copilot时代**：AI辅助人类编码（10-20%效率提升）
2. **Vibe Coding时代**：AI主导编码，人类审查（50-200%效率提升，但质量不稳定）
3. **Spec-Driven时代**：结构化AI开发（持续高效+高质量）

### 最佳实践

- ✅ 配对使用CLI工具和IDE插件
- ✅ 根据任务选择合适的工具
- ✅ 采用Spec-Driven方法进行复杂项目
- ✅ 利用CLI工具进行自动化和CI/CD集成

---

下一章，我们将深入探讨Claude Code的模块系统，了解如何通过Subagents、Skills、Commands、Hooks、MCP和Plugins打造强大的AI开发工作流。

---


# 第二章：Claude Code 模块系统深度解析

Claude Code 提供了一个强大且模块化的扩展系统，让开发者可以根据需求定制AI助手的行为和能力。理解这些模块之间的关系，不仅能让我们更好地使用工具，还能帮助我们设计出符合团队需求的自动化工作流。

## 2.1 模块关系架构图

首先，让我们通过一个可视化的架构图来理解Claude Code各个模块之间的关系：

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
| **审查员**（code-reviewer, auditor） | `Read, Grep, Glob` | 只读，防止意外修改 |
| **研究员**（analyzer, researcher） | `Read, Grep, Glob, WebFetch, WebSearch` | 只读+搜索 |
| **开发者**（developer, engineer） | `Read, Write, Edit, Bash, Glob, Grep` | 全权限 |
| **测试员**（tester, qa） | `Read, Write, Bash, Glob, Grep` | 读写+执行测试 |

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
│ 10. 使用 Plugin (pr-automation)                           │
│     - 检测到有新commit                                    │
│     - 自动创建PR                                          │
│     - 使用GitHub MCP提交PR                                │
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


# 第三章：BMad 框架：AI驱动的敏捷开发

## 3.1 BMad 简介

**BMad (Build My AI Developer)** 是一个开源的AI驱动敏捷开发框架，由社区驱动，旨在通过多专业AI代理协同工作，实现从项目想法到生产部署的完整自动化工作流。

### 核心信息

- **GitHub仓库**: https://github.com/bmad-code-org/BMAD-METHOD
- **当前版本**: v6 Alpha
- **快速安装**: `npx bmad-method@alpha install`
- **官方网站**: https://bmadcodes.com/

### BMad的核心理念

> "AI不应只是代码生成器，而应是能够理解需求、设计架构、实现功能、测试验证的完整开发团队。"

BMad通过模拟真实软件团队的角色分工和工作流程，让AI代理协同完成复杂的软件项目。

---

## 3.2 架构组成

### 四大核心模块

```
BMad Framework
├── core/        # 核心框架 + BMad Master agent
├── bmm/         # BMad Method (12 agents + 34 workflows)
├── bmb/         # BMad Builder (1 agent + 7 workflows)
└── cis/         # Creative Intelligence (5 agents + 5 workflows)
```

#### 1. Core（核心框架）

**BMad Master Agent**: 中央协调者，负责：
- 任务分解和分配
- 代理调度和协调
- 工作流状态管理
- 质量门控检查

#### 2. BMM (BMad Method)

**专业代理阵容** (12个):

| 代理角色 | 职责 | 输出产物 |
|---------|------|---------|
| **Analyst** | 市场和需求研究 | 项目简报（Project Brief） |
| **Product Manager** | 产品需求定义 | PRD（Product Requirements Document） |
| **Architect** | 技术架构设计 | 架构设计文档 + 技术栈选型 |
| **UX Designer** | 用户体验设计 | UX规范 + 交互设计 |
| **Scrum Master** | 故事创建和管理 | User Stories + Tasks |
| **Developer** | 代码实现 | 源代码 + 单元测试 |
| **QA Engineer** | 质量保证 | 测试用例 + 测试报告 |
| **Security Auditor** | 安全审查 | 安全评估报告 |
| **DevOps Engineer** | 部署和运维 | CI/CD配置 + 基础设施代码 |
| **Tech Writer** | 技术文档 | API文档 + 用户手册 |
| **Release Manager** | 发布管理 | 发布笔记 + 版本管理 |
| **Code Reviewer** | 代码审查 | 审查报告 + 改进建议 |

**工作流** (34个):
- 规划工作流（6个）：从idea到PRD
- 设计工作流（8个）：架构和UX设计
- 实施工作流（12个）：开发、测试、部署
- 质量工作流（8个）：审查、验证、优化

#### 3. BMB (BMad Builder)

快速原型构建器，包含：
- **Builder Agent**: 快速搭建项目脚手架
- **7个构建工作流**: 从模板到可运行应用

适用场景：
- MVP快速验证
- 技术栈评估
- 演示Demo制作

#### 4. CIS (Creative Intelligence)

创意增强系统，包含：
- **5个创意代理**: 创意分析、头脑风暴、故事叙述等
- **5个创意工作流**: 创意生成和优化

适用场景：
- 营销文案
- 品牌故事
- 创意设计

---

## 3.3 两阶段工作流程

BMad采用两阶段工作流，确保在开始编码前有清晰的规划和设计：

### 第一阶段：规划阶段（Agentic Planning）

这是BMad的核心创新之一：**在编写任何代码之前，完成完整的产品和技术规划**。

```
阶段1：规划（无代码生成）
├── Step 1: Analyst Agent → 项目简报
│   ├─ 市场研究（竞品分析、用户画像）
│   ├─ 可行性评估（技术、成本、时间）
│   └─ 风险识别
│
├── Step 2: Product Manager → PRD
│   ├─ 功能需求列表
│   ├─ 用户故事（Epics）
│   ├─ 优先级排序
│   └─ 验收标准
│
└── Step 3: Architect → 架构设计
    ├─ 系统架构图
    ├─ 技术栈选型（基于PRD）
    ├─ 数据模型设计
    ├─ API设计
    └─ 安全和性能考虑
```

**输出产物**:
- `docs/project-brief.md` - 项目简报
- `docs/prd.md` - 产品需求文档
- `docs/architecture.md` - 架构设计文档
- `docs/tech-stack.md` - 技术栈文档

**检查点**:
在进入第二阶段前，BMad Master会验证：
- ✅ PRD是否完整且无歧义
- ✅ 架构设计是否可行
- ✅ 技术栈选型是否合理
- ✅ 风险是否已识别和评估

### 第二阶段：实施阶段

只有在规划完全通过后，才开始代码实现。

```
阶段2：实施（代码生成）
├── Step 1: Scrum Master → 创建Stories
│   ├─ 从PRD的Epics生成User Stories
│   ├─ 将Stories分解为Tasks
│   └─ 为每个Story创建自包含文件
│       └─ 包含：需求、架构上下文、验收标准
│
├── Step 2: Developer → 实现Features
│   ├─ 读取Story文件
│   ├─ 实现功能代码
│   ├─ 编写单元测试
│   └─ 自我测试和验证
│
├── Step 3: QA Engineer → 测试验证
│   ├─ 执行测试计划
│   ├─ Bug报告和跟踪
│   └─ 回归测试
│
├── Step 4: Security Auditor → 安全审查
│   ├─ 代码安全扫描
│   ├─ 依赖漏洞检查
│   └─ 安全最佳实践验证
│
└── Step 5: Release Manager → 发布准备
    ├─ 版本号管理
    ├─ Changelog生成
    ├─ 构建和打包
    └─ 发布验证
```

**关键创新：Story文件系统**

每个User Story都有一个独立的文件，包含完整的上下文：

```markdown
# Story: User Registration

## From Epic
Epic #3: User Management

## Requirements (from PRD)
- 用户可以通过邮箱注册
- 密码强度验证（8+字符，包含大小写字母和数字）
- 邮箱验证流程
- 成功注册后自动登录

## Architecture Context (from Architecture Doc)
- Backend: Express.js + PostgreSQL
- User Model: id, email, passwordHash, emailVerified, createdAt
- Use bcrypt for password hashing (rounds=12)
- Use JWT for authentication tokens

## API Endpoints
POST /api/v1/auth/register
- Request: { email, password }
- Response: { user, token }
- Errors: 400 (validation), 409 (email exists)

## Acceptance Criteria
- [ ] 用户可以成功注册有效邮箱
- [ ] 弱密码会被拒绝
- [ ] 重复邮箱会返回错误
- [ ] 密码被正确哈希存储（不可逆）
- [ ] 返回有效的JWT token
- [ ] 单元测试覆盖率>80%
- [ ] 集成测试通过

## Dependencies
- User Model（已完成）
- JWT Utils（已完成）

## Estimated Effort
3 story points (4-6 hours)
```

**为什么Story文件重要？**

传统Vibe Coding的问题：
```
❌ 开发者代理开始实现用户注册
❌ 但它不知道：
   - 使用什么数据库？
   - 密码哈希算法是什么？
   - API格式是什么？
   - 验收标准是什么？
❌ 结果：生成的代码不符合架构，需要大量返工
```

BMad的Story文件解决方案：
```
✅ 每个Story文件是自包含的知识包
✅ 包含：需求、架构、API、验收标准
✅ 开发者代理读取Story文件，精确实现
✅ 零上下文丢失，零返工
```

---

## 3.4 三种自适应轨道

BMad根据项目复杂度，自动选择合适的轨道：

### Track 1: Quick Flow Track（快速流程）

**适用场景**:
- Bug修复
- 小型功能添加（<1天工作量）
- 代码重构
- 性能优化

**流程**:
```
Tech Spec → Implementation → Testing → Done
（跳过PRD和Architecture，直接技术规格）
```

**示例**:
```
> "修复登录页面的记住我功能"

Quick Flow:
1. Tech Spec: 分析问题，设计修复方案
2. Developer: 实现修复
3. QA: 验证修复
4. Done: 3-5分钟完成
```

### Track 2: BMad Method Track（标准流程）

**适用场景**:
- 新功能开发（1-5天工作量）
- 产品迭代
- 中型项目

**流程**:
```
Project Brief → PRD → Architecture → Stories → Implementation → Testing → Release
```

**示例**:
```
> "添加用户个人资料页面，支持头像上传和个人信息编辑"

BMad Method:
1. Analyst: 分析需求，竞品调研（5分钟）
2. PM: 编写PRD，定义功能和验收标准（10分钟）
3. Architect: 设计API和数据模型（10分钟）
4. Scrum Master: 创建Stories（3个stories）（5分钟）
5. Developer: 实现Stories（30-45分钟）
6. QA: 测试（10分钟）
7. Release: 部署（5分钟）

总计：75-90分钟，完整的产品级功能
```

### Track 3: Enterprise Method Track（企业流程）

**适用场景**:
- 大型项目（5+天工作量）
- 企业级系统
- 需要合规性的项目
- 多团队协作

**流程**:
```
Project Brief → PRD → Architecture → UX Design → Security Review → 
DevOps Planning → Stories → Implementation → Testing → Security Audit → 
Performance Testing → Release → Post-Release Monitoring
```

**额外代理**:
- **UX Designer**: 用户体验设计
- **Security Auditor**: 安全审查（规划和实施阶段）
- **DevOps Engineer**: 基础设施和CI/CD
- **Tech Writer**: 技术文档

**示例**:
```
> "构建一个多租户SaaS平台，包含用户管理、权限系统、计费系统"

Enterprise Method:
1. Analyst: 深度市场调研，竞争分析（2-4小时）
2. PM: 完整PRD，包含多个Epics（4-8小时）
3. Architect: 多层架构设计，微服务规划（4-8小时）
4. UX Designer: 用户流程和界面设计（4-8小时）
5. Security Auditor: 安全威胁建模（2-4小时）
6. DevOps Engineer: 基础设施规划（K8s, DB, Cache等）（2-4小时）
7. Scrum Master: 创建Epics和Stories（15+）（2-4小时）
8. Developer: 实现（多个Sprint）（40-80小时）
9. QA: 综合测试（10-20小时）
10. Security Audit: 渗透测试（4-8小时）
11. Performance Testing: 负载测试（4-8小时）
12. Release: 灰度发布（2-4小时）

总计：80-160小时（10-20个工作日）
```

**自动轨道选择**:

```python
# BMad Master自动判断
def select_track(task_description, code_complexity):
    if code_complexity < 50 and "fix" in task_description.lower():
        return "Quick Flow"
    elif code_complexity > 500 or "enterprise" in task_description.lower():
        return "Enterprise Method"
    else:
        return "BMad Method"
```

---

## 3.5 YAML工作流系统

BMad使用YAML定义工作流，实现复杂的代理编排。

### 工作流结构

```yaml
# bmm/workflows/feature-development.yaml

name: Feature Development Workflow
version: 1.0.0
description: Complete feature development from PRD to release

triggers:
  - event: prd_approved
  - manual: /bmad:feature-dev

inputs:
  - feature_name: string
  - epic_id: string (optional)

stages:
  - name: design
    parallel: false
    steps:
      - agent: architect
        action: design_feature
        inputs:
          - feature: ${feature_name}
          - prd: ${prd_file}
        outputs:
          - architecture_doc
        
      - agent: ux-designer
        action: design_ux
        inputs:
          - feature: ${feature_name}
          - architecture: ${architecture_doc}
        outputs:
          - ux_spec

  - name: implementation
    parallel: true  # 可以并行实现多个独立的stories
    depends_on: design
    steps:
      - agent: scrum-master
        action: create_stories
        inputs:
          - feature: ${feature_name}
          - architecture: ${architecture_doc}
          - ux_spec: ${ux_spec}
        outputs:
          - stories[]
      
      - loop: stories
        agent: developer
        action: implement_story
        inputs:
          - story: ${current_story}
        outputs:
          - code_changes
          - tests

  - name: quality_assurance
    parallel: false
    depends_on: implementation
    steps:
      - agent: qa-engineer
        action: run_tests
        outputs:
          - test_results
      
      - agent: security-auditor
        action: security_scan
        outputs:
          - security_report
      
      - condition: ${test_results.passed} && ${security_report.safe}
        then: proceed
        else: back_to(implementation)

  - name: release
    parallel: false
    depends_on: quality_assurance
    steps:
      - agent: release-manager
        action: prepare_release
        outputs:
          - release_notes
          - version
      
      - agent: devops-engineer
        action: deploy
        inputs:
          - version: ${version}
          - environment: production

quality_gates:
  - stage: implementation
    checks:
      - test_coverage > 80%
      - no_critical_issues
  
  - stage: quality_assurance
    checks:
      - all_tests_pass
      - no_security_vulnerabilities

rollback:
  on_failure:
    - notify_team
    - create_incident_report
    - rollback_deployment
```

### 工作流执行示例

```bash
# 启动feature开发工作流
> /bmad:feature-dev --feature="用户个人资料" --epic="用户管理"

BMad Master执行：
┌─────────────────────────────────────────┐
│ Stage 1: Design (串行)                   │
│  ├─ Architect: 设计API和数据模型 ✓      │
│  └─ UX Designer: 设计用户界面 ✓         │
└─────────────────────────────────────────┘
                ↓
┌─────────────────────────────────────────┐
│ Stage 2: Implementation (并行)          │
│  ├─ Scrum Master: 创建3个stories ✓     │
│  ├─ Developer: 实现Story #1 ✓ (并行)   │
│  ├─ Developer: 实现Story #2 ✓ (并行)   │
│  └─ Developer: 实现Story #3 ✓ (并行)   │
└─────────────────────────────────────────┘
                ↓
┌─────────────────────────────────────────┐
│ Stage 3: Quality Assurance (串行)       │
│  ├─ QA Engineer: 运行测试 ✓            │
│  │   ├─ 单元测试: 47/47 passed         │
│  │   ├─ 集成测试: 12/12 passed         │
│  │   └─ 覆盖率: 87%                    │
│  └─ Security Auditor: 安全扫描 ✓       │
│      └─ 0 vulnerabilities found        │
└─────────────────────────────────────────┘
                ↓
┌─────────────────────────────────────────┐
│ Quality Gate 检查                       │
│  ✓ test_coverage (87%) > 80%          │
│  ✓ no_critical_issues                 │
│  ✓ all_tests_pass                     │
│  ✓ no_security_vulnerabilities        │
└─────────────────────────────────────────┘
                ↓
┌─────────────────────────────────────────┐
│ Stage 4: Release                        │
│  ├─ Release Manager: 准备发布 ✓        │
│  │   ├─ Version: v1.3.0               │
│  │   └─ Release Notes已生成            │
│  └─ DevOps Engineer: 部署 ✓            │
│      └─ Deployed to production         │
└─────────────────────────────────────────┘

✅ Feature "用户个人资料" 已完成并部署
```

---

## 3.6 BMad 使用示例

### 示例1：快速Bug修复（Quick Flow）

```bash
> /bmad:quick-fix "修复用户登录时的记住我功能"

BMad执行：
1. Analyzer: 分析问题
   - 发现：cookie过期时间设置为1小时而不是30天
   
2. Developer: 修复
   - 修改 auth.controller.js
   - 更新 cookie maxAge 为 30天
   - 添加测试

3. QA: 验证
   - 测试"记住我"功能 ✓
   - 测试"不记住"功能 ✓

总用时：3分钟
```

### 示例2：中型功能开发（BMad Method）

```bash
> /bmad:feature "添加文件上传功能，支持图片和文档，最大10MB"

BMad执行：

=== 阶段1：规划（15分钟）===

1. Analyst Agent:
   输出: docs/brief-file-upload.md
   ```markdown
   # 文件上传功能简报
   
   ## 市场分析
   - 竞品调研：Dropbox, Google Drive
   - 用户需求：快速、可靠、支持拖拽
   
   ## 技术可行性
   - 使用现有技术栈可实现
   - 需要云存储（建议S3或类似服务）
   
   ## 风险
   - 文件大小限制需要前后端同步
   - 安全性：文件类型验证、恶意文件检测
   ```

2. Product Manager Agent:
   输出: docs/prd-file-upload.md
   ```markdown
   # PRD: 文件上传功能
   
   ## 功能需求
   1. 支持文件类型
      - 图片：jpg, png, gif (最大10MB)
      - 文档：pdf, docx (最大10MB)
   
   2. 上传方式
      - 点击上传按钮选择文件
      - 拖拽文件到指定区域
   
   3. 用户反馈
      - 显示上传进度
      - 成功/失败提示
      - 文件预览（图片）
   
   ## 非功能需求
   - 上传速度：1MB/s（最低）
   - 可用性：99.9%
   - 安全性：文件类型验证，病毒扫描
   
   ## 验收标准
   - [ ] 用户可以上传允许的文件类型
   - [ ] 超过10MB的文件会被拒绝
   - [ ] 不允许的文件类型会被拒绝
   - [ ] 显示实时上传进度
   - [ ] 上传成功后显示文件列表
   ```

3. Architect Agent:
   输出: docs/architecture-file-upload.md
   ```markdown
   # 文件上传架构设计
   
   ## 技术栈
   - 前端：React + react-dropzone
   - 后端：Express + multer
   - 存储：AWS S3 (或MinIO for self-hosted)
   
   ## 数据模型
   ```sql
   CREATE TABLE files (
     id UUID PRIMARY KEY,
     user_id UUID REFERENCES users(id),
     filename VARCHAR(255),
     original_filename VARCHAR(255),
     mime_type VARCHAR(50),
     size_bytes INTEGER,
     storage_path VARCHAR(500),
     uploaded_at TIMESTAMP DEFAULT NOW()
   );
   ```
   
   ## API设计
   POST /api/v1/files
   - Content-Type: multipart/form-data
   - Body: file (binary)
   - Response: { id, filename, url, size }
   
   GET /api/v1/files
   - Response: [ { id, filename, url, size, uploadedAt } ]
   
   DELETE /api/v1/files/:id
   - Response: { success: true }
   
   ## 安全考虑
   - 文件类型验证（magic number检查，不仅仅文件扩展名）
   - 大小限制（前端+后端双重验证）
   - 文件名消毒（防止路径遍历攻击）
   - 病毒扫描（使用ClamAV或VirusTotal API）
   ```

=== 阶段2：实施（30分钟）===

4. Scrum Master Agent:
   创建3个Stories:
   - Story #1: 后端文件上传API
   - Story #2: 前端文件上传组件
   - Story #3: 文件列表和管理

5. Developer Agent:
   并行实现3个Stories:
   
   Story #1（后端）:
   ```javascript
   // server/routes/files.js
   const multer = require('multer');
   const upload = multer({ dest: 'uploads/' });
   
   router.post('/files', auth, upload.single('file'), async (req, res) => {
     // 文件验证
     const { file } = req;
     if (!file) return res.status(400).json({ error: 'No file' });
     
     // 大小检查
     if (file.size > 10 * 1024 * 1024) {
       return res.status(400).json({ error: 'File too large' });
     }
     
     // 类型检查
     const allowedTypes = ['image/jpeg', 'image/png', 'application/pdf'];
     if (!allowedTypes.includes(file.mimetype)) {
       return res.status(400).json({ error: 'File type not allowed' });
     }
     
     // 上传到S3
     const s3Path = await uploadToS3(file);
     
     // 保存到数据库
     const fileRecord = await File.create({
       userId: req.user.id,
       filename: generateFilename(),
       originalFilename: file.originalname,
       mimeType: file.mimetype,
       sizeBytes: file.size,
       storagePath: s3Path
     });
     
     res.json({
       id: fileRecord.id,
       filename: fileRecord.filename,
       url: getPublicUrl(s3Path),
       size: fileRecord.sizeBytes
     });
   });
   ```
   
   Story #2（前端）:
   ```javascript
   // client/components/FileUpload.jsx
   import { useDropzone } from 'react-dropzone';
   
   function FileUpload() {
     const [uploading, setUploading] = useState(false);
     const [progress, setProgress] = useState(0);
     
     const onDrop = useCallback(async (acceptedFiles) => {
       const file = acceptedFiles[0];
       if (file.size > 10 * 1024 * 1024) {
         alert('File too large (max 10MB)');
         return;
       }
       
       setUploading(true);
       const formData = new FormData();
       formData.append('file', file);
       
       try {
         const response = await fetch('/api/v1/files', {
           method: 'POST',
           body: formData,
           onUploadProgress: (e) => {
             setProgress(Math.round((e.loaded * 100) / e.total));
           }
         });
         
         if (response.ok) {
           const data = await response.json();
           alert('Upload successful!');
           // 刷新文件列表
         }
       } catch (error) {
         alert('Upload failed');
       } finally {
         setUploading(false);
         setProgress(0);
       }
     }, []);
     
     const { getRootProps, getInputProps, isDragActive } = useDropzone({
       onDrop,
       accept: {
         'image/*': ['.jpeg', '.jpg', '.png'],
         'application/pdf': ['.pdf']
       },
       maxSize: 10 * 1024 * 1024
     });
     
     return (
       <div {...getRootProps()} className="dropzone">
         <input {...getInputProps()} />
         {isDragActive ? (
           <p>Drop file here...</p>
         ) : (
           <p>Drag & drop file here, or click to select</p>
         )}
         {uploading && (
           <div className="progress">
             <div style={{ width: `${progress}%` }}>{progress}%</div>
           </div>
         )}
       </div>
     );
   }
   ```
   
   Story #3: 文件列表组件（略）

6. QA Engineer Agent:
   测试结果:
   ```
   ✓ 上传JPEG图片 (2MB) - 通过
   ✓ 上传PNG图片 (8MB) - 通过
   ✓ 上传PDF文档 (5MB) - 通过
   ✓ 拒绝超大文件 (15MB) - 通过
   ✓ 拒绝不允许的文件类型 (.exe) - 通过
   ✓ 显示上传进度 - 通过
   ✓ 拖拽上传 - 通过
   ✓ 文件列表显示 - 通过
   
   覆盖率: 89%
   ```

7. Security Auditor Agent:
   安全审查:
   ```
   ✓ 文件类型验证（magic number）
   ✓ 大小限制（前后端）
   ✓ 文件名消毒
   ⚠️ 建议：添加病毒扫描
   ✓ 无SQL注入风险
   ✓ 无XSS风险
   
   总评：安全（建议添加病毒扫描）
   ```

8. Release Manager Agent:
   ```
   Version: v1.4.0
   Release Notes:
   - 新功能：文件上传（图片和PDF）
   - 支持拖拽上传
   - 实时进度显示
   - 安全验证
   
   Ready for deployment ✓
   ```

总用时：45分钟
输出：生产就绪的文件上传功能
```

---

## 3.7 BMad vs 传统开发对比

### 时间对比

| 任务 | 传统开发 | BMad | 提升 |
|------|---------|------|------|
| Bug修复 | 30-60分钟 | 3-5分钟 | 10x |
| 中型功能 | 2-3天 | 45-90分钟 | 20x |
| 大型项目 | 2-4周 | 2-4天 | 7x |

### 质量对比

| 维度 | 传统开发 | BMad |
|------|---------|------|
| **测试覆盖率** | 40-60% | 80-95% |
| **文档完整性** | 50-70% | 90-100% |
| **架构一致性** | 中等 | 高 |
| **安全性** | 手动审查 | 自动审查 |
| **技术债** | 逐渐累积 | 可控 |

### 成本对比

```
传统开发团队（中型功能）：
├─ 产品经理：4小时 × $80/h = $320
├─ 架构师：4小时 × $100/h = $400
├─ 开发者：16小时 × $70/h = $1,120
├─ QA工程师：4小时 × $60/h = $240
└─ 总计：$2,080 + 28小时

BMad（中型功能）：
├─ Claude Code Pro：$100/月
├─ 开发者监督：2小时 × $70/h = $140
└─ 总计：$240 + 2小时

节省：$1,840 (88%) + 26小时 (93%)
```

---

## 3.8 BMad 最佳实践

### 1. 项目初始化

```bash
# 安装BMad
npx bmad-method@alpha install

# 初始化项目
cd your-project
bmad init

# 配置BMad
# 编辑 .bmad/config.json
{
  "default_track": "bmad-method",
  "enable_agents": [
    "analyst",
    "product-manager",
    "architect",
    "developer",
    "qa-engineer",
    "security-auditor"
  ],
  "quality_gates": {
    "min_test_coverage": 80,
    "max_critical_issues": 0
  }
}
```

### 2. 使用合适的轨道

```bash
# Bug修复 → Quick Flow
/bmad:quick-fix "修复登录问题"

# 新功能 → BMad Method
/bmad:feature "添加用户个人资料页面"

# 大型项目 → Enterprise Method
/bmad:enterprise-project "构建多租户SaaS平台"
```

### 3. 自定义代理

```markdown
# .bmad/agents/custom-reviewer.md
---
name: custom-code-reviewer
extends: code-reviewer
tools: Read, Grep, Glob, Bash
---

你是一个专门审查React代码的审查员。

额外检查项：
- 确保使用函数组件
- 确保使用Hooks而非Class生命周期
- 确保proper PropTypes或TypeScript类型
- 检查accessibility (a11y)
- 检查性能（useMemo, useCallback使用）
```

### 4. 自定义工作流

```yaml
# .bmad/workflows/my-feature-workflow.yaml
name: My Custom Feature Workflow
extends: feature-development  # 继承标准工作流

stages:
  - name: design
    # ... 继承自父工作流
  
  - name: implementation
    steps:
      # 添加自定义步骤
      - agent: custom-reviewer
        action: review_code
        when: after(developer)
  
  # 添加新阶段
  - name: performance_testing
    depends_on: quality_assurance
    steps:
      - agent: performance-tester
        action: load_test
        inputs:
          - target_rps: 1000
          - duration: 300s
```

### 5. 集成到CI/CD

```yaml
# .github/workflows/bmad-review.yml
name: BMad AI Review

on: [pull_request]

jobs:
  ai-review:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      
      - name: Install BMad
        run: npx bmad-method@alpha install
      
      - name: Run AI Code Review
        run: bmad review --pr ${{ github.event.pull_request.number }}
      
      - name: Post Review Comments
        uses: actions/github-script@v6
        with:
          script: |
            const review = require('./bmad-review-result.json');
            github.rest.pulls.createReview({
              ...context.repo,
              pull_number: context.issue.number,
              body: review.summary,
              event: review.approved ? 'APPROVE' : 'REQUEST_CHANGES',
              comments: review.comments
            });
```

---

## 3.9 BMad 限制与注意事项

### 当前限制

1. **主要支持Claude Code**: BMad最初为Claude Code设计，对其他AI工具支持有限
2. **需要人工监督**: 虽然自动化程度高，但关键决策仍需人工审查
3. **学习曲线**: 理解工作流和代理系统需要时间
4. **成本**: 大量使用AI代理会产生API成本

### 适用性建议

✅ **适合使用BMad的场景**:
- 绿地项目（从零开始）
- 明确需求的项目
- 需要快速迭代的项目
- 小到中型团队

❌ **不太适合的场景**:
- 遗留系统维护（复杂的历史包袱）
- 需求非常模糊的探索性项目
- 高度专业化的领域（如医疗、金融的特殊规则）

---

## 3.10 核心要点总结

### BMad的核心价值

1. **结构化AI开发**: 不是随机生成代码，而是遵循软件工程最佳实践
2. **零上下文丢失**: Story文件系统确保每个代理都有完整的上下文
3. **质量内建**: 自动测试、安全审查、性能验证
4. **可扩展**: 支持自定义代理、工作流和质量门控

### 关键创新

- **两阶段工作流**: 规划与实施分离
- **Story文件系统**: 自包含的知识包
- **三种自适应轨道**: 根据复杂度选择流程
- **YAML工作流**: 声明式定义复杂流程

### 实战建议

1. **从Quick Flow开始**: 先用BMad修复小bug，熟悉流程
2. **逐步扩展**: 然后尝试中型功能（BMad Method）
3. **定制化**: 根据团队需求定制代理和工作流
4. **持续优化**: 收集反馈，优化质量门控和代理提示

---

下一章，我们将对比GitHub Spec Kit，了解两种框架的异同和各自的适用场景。

---


# 第四章：GitHub Spec Kit：规格驱动开发

## 4.1 Spec Kit 简介

**GitHub Spec Kit** 是GitHub官方推出的开源工具包，用于实现规格驱动开发（Spec-Driven Development）。它通过结构化的规格定义、技术规划和任务分解，确保AI生成的代码符合预期并易于维护。

### 核心信息

- **GitHub仓库**: https://github.com/github/spec-kit
- **支持的AI工具**: GitHub Copilot, Claude Code, Gemini CLI等11+工具
- **官方文档**: https://github.blog/ai-and-ml/generative-ai/spec-driven-development-with-ai-get-started-with-a-new-open-source-toolkit/

### Spec Kit的核心理念

> **"意图是真理的源泉，代码只是意图的实现。"**
> 
> "传统：代码是真理的源泉"
> "Spec Kit：意图（规格）是真理的源泉"

这意味着：
- ✅ **规格是稳定的契约**: 即使实现变化，规格保持不变
- ✅ **代码是可迭代的**: 可以重新生成而不影响规格
- ✅ **AI使规格可执行**: 规格不再只是文档，而是直接驱动开发

---

## 4.2 核心架构

Spec Kit将开发过程分为4个明确的阶段，每个阶段都有清晰的输入、输出和检查点。

### 四阶段流程

```
Specify (规格定义)
    ↓
Plan (技术规划)
    ↓
Tasks (任务分解)
    ↓
Implement (实现)
```

每个阶段的边界是**质量门控**（Quality Gate），只有当前阶段完全验证后才能进入下一阶段。

---

## 4.3 详细阶段说明

### 阶段0: Constitution（宪法）

在开始任何项目之前，需要先定义项目的"宪法"——核心原则和约束。

**命令**: `/speckit.constitution`

**目的**: 建立项目治理原则，作为后续所有决策的基础。

**内容**:

```markdown
# Project Constitution

## Code Quality Principles
- 所有代码必须有测试（最低80%覆盖率）
- 遵循DRY原则（Don't Repeat Yourself）
- 优先使用组合而非继承
- 代码review必须在merge前完成

## Testing Standards
- 单元测试：测试单个函数/方法
- 集成测试：测试组件交互
- E2E测试：测试关键用户流程
- 所有测试必须自动化

## User Experience Consistency
- 遵循Material Design指南
- 响应式设计（移动端优先）
- 可访问性（WCAG 2.1 AA标准）
- 加载时间<2秒

## Performance Requirements
- API响应时间<200ms (P95)
- 页面首次渲染<1秒
- 支持1000并发用户
- 数据库查询必须有索引

## Security Standards
- 所有API必须认证
- 敏感数据必须加密
- 遵循OWASP Top 10
- 定期安全审计

## Documentation Requirements
- API文档（OpenAPI格式）
- 架构决策记录（ADR）
- README（项目概述、安装、使用）
- 内联代码注释（复杂逻辑）
```

**为什么需要Constitution？**

Constitution作为"北极星"，确保所有AI生成的代码都符合项目标准。

```
没有Constitution：
> "添加用户登录功能"
→ AI生成代码，但不知道：
  - 测试标准是什么？
  - 性能要求是什么？
  - 安全标准是什么？
→ 结果：代码可能缺少测试、不安全、性能差

有Constitution：
> "添加用户登录功能"
→ AI自动遵循：
  ✓ 添加单元测试和集成测试（覆盖率>80%）
  ✓ 使用JWT token（符合安全标准）
  ✓ API响应时间<200ms（符合性能要求）
  ✓ 生成API文档（符合文档要求）
```

---

### 阶段1: Specify（规格定义）

**命令**: `/speckit.specify`

**目的**: 定义"是什么"和"为什么"，而不是"怎么做"。

**核心原则**:
- **高层次描述**: 避免技术细节
- **关注结果**: 描述预期行为，而非实现方式
- **用户视角**: 从用户需求出发

**规格文档结构**:

```markdown
# Spec: User Authentication

## Overview
为Web应用添加用户认证系统，支持邮箱/密码注册和登录。

## Goals
1. 让新用户能够注册账号
2. 让现有用户能够安全登录
3. 保护用户数据安全

## User Stories

### Story 1: 用户注册
**作为** 新用户
**我想要** 使用邮箱和密码注册账号
**以便** 可以使用应用的完整功能

**验收标准**:
- 用户输入有效邮箱和密码可以成功注册
- 弱密码会被拒绝（<8字符或缺少大小写字母/数字）
- 已存在的邮箱会显示错误提示
- 注册成功后自动登录

### Story 2: 用户登录
**作为** 现有用户
**我想要** 使用邮箱和密码登录
**以便** 访问我的账号

**验收标准**:
- 正确的邮箱和密码可以成功登录
- 错误的密码会显示错误提示
- 不存在的邮箱会显示错误提示
- 登录后可以访问受保护的页面

### Story 3: 记住我
**作为** 用户
**我想要** 选择"记住我"选项
**以便** 下次访问时不需要重新登录

**验收标准**:
- 勾选"记住我"后，30天内无需重新登录
- 不勾选时，关闭浏览器后需要重新登录

## Non-Goals (不做的事)
- ❌ 不支持第三方登录（Google, Facebook）
- ❌ 不支持双因素认证（2FA）
- ❌ 不支持手机号注册

## Success Metrics
- 注册转化率 >70%
- 登录成功率 >95%
- 平均登录时间 <3秒

## Assumptions
- 用户已有邮箱
- 用户可以记住密码或使用密码管理器
- 应用有数据库支持

## Out of Scope
- 密码重置（将在后续版本实现）
- 邮箱验证（将在后续版本实现）
```

**关键点**:
- ✅ **描述性的**: "用户可以使用邮箱注册"
- ❌ **避免实现细节**: 不说"使用bcrypt哈希密码"或"使用JWT token"

---

### 阶段2: Plan（技术规划）

**命令**: `/speckit.plan`

**目的**: 将规格转化为技术实现方案，但仍保持高层次。

**输入**: Specify阶段的规格文档

**输出**: 技术规划文档

**规划文档结构**:

```markdown
# Technical Plan: User Authentication

## High-Level Approach

### Architecture Choice
- **前后端分离架构**: React前端 + Express后端
- **RESTful API**: 清晰的API端点
- **JWT Token认证**: Stateless，适合扩展

### Data Model

#### User Table
```sql
CREATE TABLE users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT NOW(),
  updated_at TIMESTAMP DEFAULT NOW()
);

CREATE INDEX idx_users_email ON users(email);
```

#### Session (optional for "Remember Me")
```sql
CREATE TABLE sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES users(id),
  token VARCHAR(512) UNIQUE NOT NULL,
  expires_at TIMESTAMP NOT NULL,
  created_at TIMESTAMP DEFAULT NOW()
);
```

### API Design

#### POST /api/auth/register
**Request**:
```json
{
  "email": "user@example.com",
  "password": "SecurePass123"
}
```

**Success Response (201)**:
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com"
  },
  "token": "jwt.token.here"
}
```

**Error Responses**:
- 400: { "error": "Invalid email format" }
- 400: { "error": "Password too weak" }
- 409: { "error": "Email already exists" }

#### POST /api/auth/login
**Request**:
```json
{
  "email": "user@example.com",
  "password": "SecurePass123",
  "rememberMe": true
}
```

**Success Response (200)**:
```json
{
  "user": {
    "id": "uuid",
    "email": "user@example.com"
  },
  "token": "jwt.token.here"
}
```

**Error Responses**:
- 401: { "error": "Invalid credentials" }
- 400: { "error": "Missing required fields" }

### Security Considerations
- **Password Hashing**: bcrypt with 12 rounds
- **Token Expiration**: 
  - Access token: 15 minutes
  - Refresh token (Remember Me): 30 days
- **Input Validation**: 
  - Email: RFC 5322 format
  - Password: Min 8 chars, include uppercase, lowercase, number
- **Rate Limiting**: Max 5 login attempts per minute per IP

### Performance Considerations
- **Database Indexing**: Email field indexed for fast lookup
- **Token Verification**: JWT验证无需数据库查询（stateless）
- **Password Hashing**: Async处理，避免阻塞

### Testing Strategy
- **Unit Tests**: 
  - Password validation logic
  - JWT token generation/verification
  - Email validation
- **Integration Tests**:
  - Registration flow (success + failure cases)
  - Login flow (success + failure cases)
  - Token refresh flow
- **E2E Tests**:
  - User registers → logs in → accesses protected page
  - User with wrong password → sees error

### Dependencies
- **Backend**:
  - express: Web framework
  - bcrypt: Password hashing
  - jsonwebtoken: JWT implementation
  - validator: Email validation
- **Frontend**:
  - react: UI library
  - axios: HTTP client
  - react-router: Routing

### Rollout Plan
1. **Phase 1**: 实现注册和登录（无"记住我"）
2. **Phase 2**: 添加"记住我"功能
3. **Phase 3**: 添加监控和分析

### Risks and Mitigations
- **Risk**: 密码哈希性能影响响应时间
  - **Mitigation**: 使用异步哈希，设置超时警报
- **Risk**: Token被窃取
  - **Mitigation**: 使用HTTPS，设置短过期时间
```

**关键点**:
- 提供技术方向，但不是逐行代码
- 清晰的API设计和数据模型
- 考虑安全、性能、测试

**检查点**:
在进入Tasks阶段前，确认：
- ✅ 技术方案是否可行？
- ✅ API设计是否清晰？
- ✅ 是否考虑了安全和性能？

---

### 阶段3: Tasks（任务分解）

**命令**: `/speckit.tasks`

**目的**: 将技术规划分解为可执行的具体任务。

**输入**: Plan阶段的技术规划文档

**输出**: 任务列表（Todo list）

**任务列表结构**:

```markdown
# Tasks: User Authentication

## Backend Tasks

### Task 1: 设置数据库模型
- [ ] 创建User模型（id, email, password_hash, created_at, updated_at）
- [ ] 创建数据库迁移文件
- [ ] 添加email索引
- [ ] 编写模型单元测试
**Estimated**: 1 hour

### Task 2: 实现密码哈希工具
- [ ] 创建 utils/password.js
- [ ] 实现 hashPassword(password) → hash
- [ ] 实现 verifyPassword(password, hash) → boolean
- [ ] 验证bcrypt rounds=12
- [ ] 编写单元测试（正确密码、错误密码、边界情况）
**Estimated**: 30 minutes

### Task 3: 实现JWT工具
- [ ] 创建 utils/jwt.js
- [ ] 实现 generateToken(userId) → token
- [ ] 实现 verifyToken(token) → { userId } or error
- [ ] 设置token过期时间（15分钟）
- [ ] 编写单元测试
**Estimated**: 30 minutes

### Task 4: 实现注册接口
- [ ] 创建 POST /api/auth/register 路由
- [ ] 验证请求体（email格式、密码强度）
- [ ] 检查email是否已存在
- [ ] 哈希密码
- [ ] 创建用户记录
- [ ] 生成JWT token
- [ ] 返回用户信息和token
- [ ] 处理错误情况（400, 409）
- [ ] 编写集成测试（成功、邮箱已存在、弱密码、无效邮箱）
**Estimated**: 2 hours

### Task 5: 实现登录接口
- [ ] 创建 POST /api/auth/login 路由
- [ ] 验证请求体
- [ ] 查找用户（by email）
- [ ] 验证密码
- [ ] 生成JWT token（考虑rememberMe）
- [ ] 返回用户信息和token
- [ ] 处理错误情况（401, 400）
- [ ] 编写集成测试（成功、错误密码、不存在的邮箱）
**Estimated**: 1.5 hours

### Task 6: 实现认证中间件
- [ ] 创建 middleware/auth.js
- [ ] 从Authorization header提取token
- [ ] 验证token
- [ ] 将用户信息添加到req.user
- [ ] 处理错误（无token、无效token、过期token）
- [ ] 编写单元测试
**Estimated**: 1 hour

## Frontend Tasks

### Task 7: 创建注册页面
- [ ] 创建 pages/Register.jsx
- [ ] 表单字段：email, password, confirmPassword
- [ ] 客户端验证（email格式、密码强度、密码匹配）
- [ ] 提交到 POST /api/auth/register
- [ ] 处理成功（重定向到dashboard）
- [ ] 处理错误（显示错误消息）
- [ ] 添加加载状态
**Estimated**: 2 hours

### Task 8: 创建登录页面
- [ ] 创建 pages/Login.jsx
- [ ] 表单字段：email, password, rememberMe
- [ ] 客户端验证
- [ ] 提交到 POST /api/auth/login
- [ ] 存储token（localStorage或cookie）
- [ ] 处理成功（重定向）
- [ ] 处理错误（显示错误消息）
**Estimated**: 2 hours

### Task 9: 实现认证上下文
- [ ] 创建 contexts/AuthContext.jsx
- [ ] 提供登录、登出、当前用户状态
- [ ] 从localStorage恢复token
- [ ] 自动验证token（页面加载时）
- [ ] 添加protected route wrapper
**Estimated**: 1.5 hours

## Testing Tasks

### Task 10: 编写E2E测试
- [ ] 测试完整注册流程
- [ ] 测试完整登录流程
- [ ] 测试"记住我"功能
- [ ] 测试受保护页面访问
- [ ] 测试登出功能
**Estimated**: 2 hours

## Documentation Tasks

### Task 11: API文档
- [ ] 使用OpenAPI生成文档
- [ ] 添加示例请求和响应
- [ ] 添加错误码说明
**Estimated**: 1 hour

---

## Summary
**Total Tasks**: 11
**Estimated Time**: 15.5 hours
**Priority**: All tasks are required for MVP

## Dependencies
```
Task 1 (DB模型)
  ↓
Task 2 (密码哈希) + Task 3 (JWT)
  ↓
Task 4 (注册) + Task 5 (登录)
  ↓
Task 6 (中间件)

Parallel:
Task 7 (注册页面) + Task 8 (登录页面)
  ↓
Task 9 (Auth上下文)
  ↓
Task 10 (E2E测试)

Task 11 (文档) - 可以并行
```
```

**关键点**:
- 每个任务都具体且可操作
- 包含验收标准（checkbox列表）
- 估算工作量
- 明确依赖关系

**检查点**:
- ✅ 任务是否足够具体？
- ✅ 是否涵盖所有功能点？
- ✅ 是否包含测试任务？

---

### 阶段4: Implement（实现）

**命令**: `/speckit.implement`

**目的**: 执行任务列表，生成代码。

**工作模式**: 测试驱动开发（TDD）

**实施流程**:

```
对于每个任务：
1. 理解任务需求
2. 编写测试（先写测试）
3. 实现代码（让测试通过）
4. 重构（优化代码）
5. 验证（运行所有测试）
6. 标记任务完成
```

**实际执行示例**:

```bash
> /speckit.implement

AI开始执行Task List:

┌──────────────────────────────────────────────┐
│ Task 1: 设置数据库模型                         │
└──────────────────────────────────────────────┘

Step 1: 编写测试
📝 创建 server/models/__tests__/User.test.js
```javascript
const { User } = require('../User');

describe('User Model', () => {
  test('should create user with valid data', async () => {
    const user = await User.create({
      email: 'test@example.com',
      password_hash: 'hashedpassword'
    });
    expect(user.id).toBeDefined();
    expect(user.email).toBe('test@example.com');
  });
  
  test('should reject duplicate email', async () => {
    await User.create({ email: 'test@example.com', password_hash: 'hash' });
    await expect(
      User.create({ email: 'test@example.com', password_hash: 'hash2' })
    ).rejects.toThrow();
  });
});
```

Step 2: 实现模型
📝 创建 server/models/User.js
```javascript
const { DataTypes } = require('sequelize');
const { sequelize } = require('../database');

const User = sequelize.define('User', {
  id: {
    type: DataTypes.UUID,
    defaultValue: DataTypes.UUIDV4,
    primaryKey: true
  },
  email: {
    type: DataTypes.STRING,
    allowNull: false,
    unique: true,
    validate: {
      isEmail: true
    }
  },
  password_hash: {
    type: DataTypes.STRING,
    allowNull: false
  }
}, {
  timestamps: true,
  underscored: true
});

module.exports = { User };
```

Step 3: 创建迁移
📝 创建 server/migrations/001_create_users.js
```javascript
module.exports = {
  up: async (queryInterface, Sequelize) => {
    await queryInterface.createTable('users', {
      id: {
        type: Sequelize.UUID,
        defaultValue: Sequelize.UUIDV4,
        primaryKey: true
      },
      email: {
        type: Sequelize.STRING,
        allowNull: false,
        unique: true
      },
      password_hash: {
        type: Sequelize.STRING,
        allowNull: false
      },
      created_at: {
        type: Sequelize.DATE,
        defaultValue: Sequelize.NOW
      },
      updated_at: {
        type: Sequelize.DATE,
        defaultValue: Sequelize.NOW
      }
    });
    
    await queryInterface.addIndex('users', ['email']);
  },
  
  down: async (queryInterface) => {
    await queryInterface.dropTable('users');
  }
};
```

Step 4: 运行测试
```
$ npm test -- User.test.js
✓ should create user with valid data
✓ should reject duplicate email

Tests: 2 passed, 2 total
```

✅ Task 1 完成！

┌──────────────────────────────────────────────┐
│ Task 2: 实现密码哈希工具                       │
└──────────────────────────────────────────────┘

Step 1: 编写测试
📝 创建 server/utils/__tests__/password.test.js
```javascript
const { hashPassword, verifyPassword } = require('../password');

describe('Password Utils', () => {
  test('should hash password', async () => {
    const hash = await hashPassword('SecurePass123');
    expect(hash).toBeDefined();
    expect(hash).not.toBe('SecurePass123');
    expect(hash.startsWith('$2b$12$')).toBe(true);  // bcrypt round 12
  });
  
  test('should verify correct password', async () => {
    const password = 'SecurePass123';
    const hash = await hashPassword(password);
    const isValid = await verifyPassword(password, hash);
    expect(isValid).toBe(true);
  });
  
  test('should reject incorrect password', async () => {
    const hash = await hashPassword('SecurePass123');
    const isValid = await verifyPassword('WrongPass', hash);
    expect(isValid).toBe(false);
  });
});
```

Step 2: 实现工具
📝 创建 server/utils/password.js
```javascript
const bcrypt = require('bcrypt');

const SALT_ROUNDS = 12;

async function hashPassword(password) {
  return bcrypt.hash(password, SALT_ROUNDS);
}

async function verifyPassword(password, hash) {
  return bcrypt.compare(password, hash);
}

module.exports = { hashPassword, verifyPassword };
```

Step 3: 运行测试
```
$ npm test -- password.test.js
✓ should hash password
✓ should verify correct password
✓ should reject incorrect password

Tests: 3 passed, 3 total
```

✅ Task 2 完成！

... (继续Task 3-11)

┌──────────────────────────────────────────────┐
│ 所有任务完成！                                 │
│                                              │
│ ✅ 11/11 tasks completed                     │
│ ✅ 47/47 tests passed                        │
│ ✅ Coverage: 89%                             │
│                                              │
│ 🎉 User Authentication功能已完成并通过测试    │
└──────────────────────────────────────────────┘
```

**关键特性**:
1. **TDD优先**: 先写测试，后写实现
2. **增量验证**: 每完成一个任务就运行测试
3. **自动文档**: 代码即文档，测试即规格
4. **质量保证**: 最终验证覆盖率和测试通过率

---

## 4.4 Spec Kit 文件组织

Spec Kit推荐的项目结构：

```
project/
├── .specify/                      # Spec Kit 配置和模板
│   ├── prompts/                   # 自定义prompts
│   │   ├── specify.md
│   │   ├── plan.md
│   │   ├── tasks.md
│   │   └── implement.md
│   ├── templates/                 # 文档模板
│   └── config.json                # Spec Kit配置
│
├── specs/                         # 规格文档
│   ├── constitution.md            # 项目宪法
│   ├── features/
│   │   ├── user-auth.spec.md     # Specify阶段输出
│   │   ├── user-auth.plan.md     # Plan阶段输出
│   │   └── user-auth.tasks.md    # Tasks阶段输出
│   └── archive/                   # 历史规格
│
├── src/                           # 源代码
│   ├── server/
│   │   ├── models/
│   │   ├── routes/
│   │   ├── utils/
│   │   └── middleware/
│   └── client/
│       ├── pages/
│       ├── components/
│       └── contexts/
│
├── tests/                         # 测试
│   ├── unit/
│   ├── integration/
│   └── e2e/
│
└── docs/                          # 文档
    ├── api/
    ├── architecture/
    └── decisions/  (ADRs)
```

---

## 4.5 Spec Kit vs BMad 详细对比

| 维度 | GitHub Spec Kit | BMad Method |
|------|----------------|-------------|
| **哲学** | 规格驱动（Spec-Driven） | AI敏捷开发（AI-Driven Agile） |
| **流程结构** | 4阶段线性（Specify → Plan → Tasks → Implement） | 2阶段+3轨道自适应（Planning + Implementation） |
| **AI代理数量** | 单一Main Agent + 工具 | 12-18个专业代理协同 |
| **质量门控** | 每阶段之间（4个检查点） | 每Story、每Stage（10+检查点） |
| **规格形式** | Markdown文档 | Story文件系统（自包含） |
| **适用规模** | 小到中型项目（1-10人） | 小型到企业级（1-50+人） |
| **学习曲线** | 较低（4个命令） | 中等（多代理+工作流） |
| **灵活性** | 高（可定制prompt） | 高（可定制代理+工作流） |
| **输出** | 规格文档+代码 | PRD+架构+Story+代码+文档 |
| **工具支持** | 11+ AI工具（CLI-agnostic） | 主要Claude Code |
| **上手时间** | 10-30分钟 | 1-2小时 |
| **项目类型** | 绿地项目（0 to 1） | 绿地+产品迭代 |
| **文档完整性** | 中等（规格+代码） | 高（PRD+架构+API+测试） |
| **代理协作** | 无（单一代理） | 高（12+代理协同） |
| **成本** | 低（单一代理调用） | 中到高（多代理调用） |

### 详细对比：开发用户认证功能

| 阶段 | Spec Kit | BMad |
|------|---------|------|
| **规划** | Specify (5min) → Plan (10min) | Analyst (5min) → PM (10min) → Architect (10min) |
| **任务分解** | Tasks (5min，11个任务） | Scrum Master (5min，Story文件） |
| **实现** | Implement (40min，逐个任务） | Developer (30min，并行Stories） + QA (10min) + Security (5min) |
| **文档** | 规格文档+API文档 | PRD+架构+API+测试报告+发布笔记 |
| **总用时** | ~60分钟 | ~75分钟 |
| **输出** | 代码+规格+基础文档 | 代码+完整文档+测试+审查报告 |
| **质量保证** | 开发者负责测试 | 专门QA代理+Security代理 |

---

## 4.6 Spec Kit 使用最佳实践

### 1. 项目初始化

```bash
# 安装Spec Kit
uvx --from git+https://github.com/github/spec-kit.git specify init my-project

# 目录结构
my-project/
├── .specify/
│   ├── prompts/
│   └── config.json
└── specs/
    └── constitution.md
```

### 2. 编写Constitution

```bash
> /speckit.constitution

# 引导AI创建项目宪法
AI: "让我们定义你的项目的核心原则..."
AI: "你使用什么技术栈？"
You: "React + Express + PostgreSQL"
AI: "测试覆盖率要求？"
You: "最低80%"
AI: "性能要求？"
You: "API <200ms, 页面<2s"

# AI生成 specs/constitution.md
```

### 3. 定义第一个功能

```bash
> /speckit.specify

AI: "描述你想要构建的功能..."
You: "用户认证系统，支持邮箱和密码登录"

AI: "主要用户故事是什么？"
You: "1. 用户注册 2. 用户登录 3. 记住我功能"

AI: "成功指标是什么？"
You: "注册转化率>70%，登录成功率>95%"

# AI生成 specs/features/user-auth.spec.md
```

### 4. 技术规划

```bash
> /speckit.plan

# AI读取spec文件，生成技术规划
# 输出: specs/features/user-auth.plan.md
```

### 5. 任务分解

```bash
> /speckit.tasks

# AI读取plan文件，生成任务列表
# 输出: specs/features/user-auth.tasks.md
```

### 6. 实现

```bash
> /speckit.implement

# AI逐个执行任务，TDD模式
```

### 7. 迭代和更新

```markdown
# 当需求变化时
> /speckit.specify --update user-auth

AI: "发现现有规格：user-auth.spec.md"
AI: "你想要添加、修改还是删除内容？"
You: "添加双因素认证"

# AI更新spec，然后自动传播到plan和tasks
```

---

## 4.7 自定义Spec Kit

### 自定义Prompts

```markdown
# .specify/prompts/specify.md

你是一个需求分析专家。你的任务是帮助用户定义清晰的功能规格。

## 指南
1. 从用户需求开始，不要技术细节
2. 使用用户故事格式："作为...我想要...以便..."
3. 定义明确的验收标准
4. 列出成功指标
5. 明确不做的事情（Non-Goals）

## 输出格式
参考项目Constitution（{constitution_file}）中定义的标准。

确保规格包含：
- [ ] Overview
- [ ] Goals
- [ ] User Stories (with acceptance criteria)
- [ ] Non-Goals
- [ ] Success Metrics
- [ ] Assumptions
```

### 自定义配置

```json
// .specify/config.json
{
  "version": "1.0",
  "constitution": "specs/constitution.md",
  "templates": {
    "spec": ".specify/templates/spec-template.md",
    "plan": ".specify/templates/plan-template.md",
    "tasks": ".specify/templates/tasks-template.md"
  },
  "defaults": {
    "test_coverage_min": 80,
    "implementation_mode": "tdd"
  },
  "integrations": {
    "github": {
      "create_issues_from_tasks": true,
      "link_specs_to_prs": true
    },
    "jira": {
      "sync_tasks": false
    }
  }
}
```

---

## 4.8 Spec Kit 限制与建议

### 当前限制

1. **需要人工指导**: 每个阶段需要人工确认才能进入下一阶段
2. **单一代理**: 没有专业化的代理分工
3. **文档维护**: 需要手动同步spec、plan和tasks的变更
4. **有限的工作流自动化**: 不像BMad那样有YAML工作流编排

### 适用性建议

✅ **适合使用Spec Kit的场景**:
- 需求明确的新项目
- 小到中型团队（1-10人）
- 希望保持简单性
- 需要跨多种AI工具（GitHub Copilot, Claude, Gemini等）
- 想要学习规格驱动开发

❌ **不太适合的场景**:
- 需求非常模糊的探索性项目
- 大型企业项目（需要更多治理）
- 遗留系统维护

---

## 4.9 核心要点总结

### Spec Kit的核心价值

1. **规格即真理**: 代码可以重写，规格是稳定的契约
2. **渐进式明确**: 从高层次逐步细化到可执行
3. **工具无关**: 支持多种AI工具
4. **简单易学**: 4个命令即可上手

### 关键创新

- **宪法系统（Constitution）**: 定义项目治理原则
- **四阶段流程**: 清晰的进度路径
- **质量门控**: 每阶段验证后才能继续
- **TDD强制**: 实施阶段自动采用测试驱动

### 实战建议

1. **从Constitution开始**: 投入时间定义好项目原则
2. **Specify要详细**: 越详细的规格，后续越顺利
3. **Plan要技术**: 但不要过度设计
4. **Tasks要具体**: 确保每个任务可以独立完成
5. **Implement要测试**: TDD不是可选，是必须

### Spec Kit vs BMad：如何选择？

**选择Spec Kit如果**:
- ✅ 团队<10人
- ✅ 项目需求明确
- ✅ 希望保持简单
- ✅ 使用多种AI工具

**选择BMad如果**:
- ✅ 需要完整的敏捷工作流
- ✅ 需要多代理协同
- ✅ 企业级治理需求
- ✅ 主要使用Claude Code

**两者结合**:
```
使用Spec Kit定义规格 + 使用BMad实施
├─ Spec Kit: Constitution + Specify + Plan
└─ BMad: 从Plan生成Stories → 多代理实施
```

---

下一章，我们将探讨如何根据团队的实际需求，定制化开发流程，包括具体的project-scaffolding实现案例。

---

