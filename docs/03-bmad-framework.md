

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

## 3.2 理解 Workflow：BMad 的核心机制

在深入了解BMad架构之前，我们需要先理解**Workflow（工作流）**这个核心概念，以及它如何与Claude Code的模块系统协同工作。

### 3.2.1 什么是 Workflow？

**Workflow（工作流）**是BMad的核心执行单元，它定义了：
- 📋 **做什么**：完成某个特定任务（如"生成PRD"、"实现功能"）
- 👥 **谁来做**：调用哪些Subagents（如Analyst、Developer）
- 🔄 **怎么做**：执行步骤和顺序
- ✅ **验收标准**：什么时候算完成

**类比理解**：
- Workflow = 公司的SOP（标准操作流程）
- 定义了"当需要发布产品时，应该执行哪些步骤，由哪些部门负责"

### 3.2.2 Workflow 的实现原理

BMad的Workflow实际上是**使用Claude Code的Command机制实现的**。每个workflow就是一个精心设计的Slash Command。

**实现方式**：

```markdown
# .claude/commands/bmad/generate-prd.md
# 这就是一个Workflow！

---
description: 生成产品需求文档（BMad Workflow）
usage: /bmad:generate-prd
---

# 📋 PRD 生成工作流

## 第1步：调用 Analyst Subagent
> 使用 bmad-analyst subagent 分析项目需求

分析师应该：
- 进行市场研究
- 分析竞品
- 识别用户画像
- 评估可行性

输出产物：`docs/project-brief.md`

## 第2步：调用 Product Manager Subagent
> 使用 bmad-pm subagent 基于项目简报生成PRD

产品经理应该：
- 阅读 `docs/project-brief.md`
- 定义功能需求列表
- 创建用户故事（Epics）
- 设定优先级和验收标准

输出产物：`docs/prd.md`

## 第3步：质量检查
验证PRD是否包含：
- [ ] 明确的功能需求列表
- [ ] 至少3个用户故事（Epics）
- [ ] 每个Epic有验收标准
- [ ] 优先级排序

如果检查失败，返回第2步修正。
```

**关键洞察**：
- ✅ Workflow = 结构化的 Slash Command
- ✅ 每个步骤通过提示词调用特定的Subagent
- ✅ BMad Master Agent读取并执行这些Command

### 3.2.3 Workflow 与 Claude Code 模块的关系

下面的架构图展示了Workflow如何与Command、Subagent、Skill协同工作：

```mermaid
graph TB
    User[👤 用户输入<br/>idea/task]

    subgraph BMad["🎯 BMad Workflow 层"]
        Master[BMad Master Agent<br/>工作流编排器<br/>读取和执行workflows]

        WF1[Workflow 1<br/>generate-prd<br/>Slash Command]
        WF2[Workflow 2<br/>implement-feature<br/>Slash Command]
        WF3[Workflow 3<br/>deploy-app<br/>Slash Command]

        Master -->|选择并执行| WF1
        Master -->|选择并执行| WF2
        Master -->|选择并执行| WF3
    end

    subgraph Execution["⚙️ Claude Code 执行层"]
        subgraph Agents["Subagents（专业执行者）"]
            SA1[Analyst<br/>市场分析]
            SA2[Product Manager<br/>需求定义]
            SA3[Developer<br/>代码实现]
            SA4[QA Engineer<br/>测试验证]
        end

        subgraph Skills["Skills（方法论指导）"]
            SK1[security-best-practices<br/>安全方法论]
            SK2[testing-patterns<br/>测试模式]
            SK3[api-design<br/>API设计规范]
        end

        subgraph Tools["工具集"]
            T1[Read/Write<br/>文件操作]
            T2[Bash/Git<br/>命令执行]
            T3[MCP<br/>外部系统]
        end
    end

    subgraph Output["📦 产物输出"]
        D1[文档产物<br/>project-brief.md<br/>prd.md<br/>architecture.md]
        D2[代码产物<br/>源代码<br/>测试代码]
        D3[部署产物<br/>CI/CD配置<br/>Docker配置]
    end

    User -->|触发 /bmad:generate-prd| Master

    WF1 -->|步骤1: 调用| SA1
    WF1 -->|步骤2: 调用| SA2

    WF2 -->|步骤1: 调用| SA3
    WF2 -->|步骤2: 调用| SA4

    SA1 -.自动激活.-> SK3
    SA3 -.自动激活.-> SK1
    SA4 -.自动激活.-> SK2

    SA1 -->|使用| T1
    SA2 -->|使用| T1
    SA3 -->|使用| T1
    SA3 -->|使用| T2
    SA4 -->|使用| T2

    SA1 -->|生成| D1
    SA2 -->|生成| D1
    SA3 -->|生成| D2
    SA4 -->|生成| D3

    style Master fill:#4A90E2,stroke:#2E5C8A,stroke-width:3px,color:#fff
    style WF1 fill:#50C878,stroke:#2E7D4E,stroke-width:2px
    style WF2 fill:#50C878,stroke:#2E7D4E,stroke-width:2px
    style WF3 fill:#50C878,stroke:#2E7D4E,stroke-width:2px

    classDef agentStyle fill:#FFB347,stroke:#CC8A3A,stroke-width:2px
    classDef skillStyle fill:#9B59B6,stroke:#7D3C98,stroke-width:2px
    classDef toolStyle fill:#95A5A6,stroke:#7F8C8D,stroke-width:2px
    classDef outputStyle fill:#E8F5E9,stroke:#4CAF50,stroke-width:2px

    class SA1,SA2,SA3,SA4 agentStyle
    class SK1,SK2,SK3 skillStyle
    class T1,T2,T3 toolStyle
    class D1,D2,D3 outputStyle
```

### 3.2.4 执行流程详解

让我们通过一个具体例子，理解workflow的完整执行过程：

**场景**：用户输入 `/bmad:generate-prd` 创建产品需求文档

```
┌─────────────────────────────────────────────────────────────┐
│ 1. 用户触发 Workflow                                         │
│    > /bmad:generate-prd                                     │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 2. BMad Master Agent 读取 Command                           │
│    - 读取 .claude/commands/bmad/generate-prd.md            │
│    - 解析工作流步骤                                          │
│    - 准备执行计划                                            │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 3. 执行步骤1：调用 Analyst Subagent                         │
│    Master: "使用 bmad-analyst subagent 分析项目需求"        │
│    ↓                                                         │
│    Analyst Subagent 启动：                                   │
│    - 读取用户的项目idea                                      │
│    - 自动激活 "market-research" skill（如果有）             │
│    - 使用 WebSearch 工具进行竞品分析                         │
│    - 使用 Write 工具生成 docs/project-brief.md              │
│    - 返回结果给 Master                                       │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 4. Master 检查步骤1结果                                      │
│    ✅ project-brief.md 已生成                                │
│    ✅ 包含必要的章节（市场、用户、可行性）                    │
│    → 继续步骤2                                               │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 5. 执行步骤2：调用 Product Manager Subagent                 │
│    Master: "使用 bmad-pm subagent 基于简报生成PRD"          │
│    ↓                                                         │
│    PM Subagent 启动：                                        │
│    - 使用 Read 工具读取 docs/project-brief.md               │
│    - 自动激活 "requirements-engineering" skill              │
│    - 将需求分解为Epics和Features                             │
│    - 使用 Write 工具生成 docs/prd.md                        │
│    - 返回结果给 Master                                       │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 6. Master 执行质量检查                                       │
│    检查清单：                                                │
│    ✅ PRD包含功能需求列表                                    │
│    ✅ 至少有3个Epics                                         │
│    ✅ 每个Epic有验收标准                                     │
│    ✅ 有优先级排序                                           │
│    → Workflow 完成！                                         │
└─────────────────────────────────────────────────────────────┘
                        ↓
┌─────────────────────────────────────────────────────────────┐
│ 7. 输出结果给用户                                            │
│    ✓ 生成了 docs/project-brief.md                           │
│    ✓ 生成了 docs/prd.md                                     │
│    ✓ 质量检查全部通过                                        │
│    → 可以进入下一个workflow（如 /bmad:design-architecture）│
└─────────────────────────────────────────────────────────────┘
```

### 3.2.5 关键机制总结

理解了workflow的实现原理，我们可以总结出BMad的几个关键机制：

#### 1. Workflow = Command + Subagent 编排

| 概念 | 在Claude Code中的实现 | 在BMad中的角色 |
|------|---------------------|---------------|
| **Workflow定义** | Slash Command（.md文件） | 工作流模板和步骤 |
| **Workflow执行** | Main Agent读取Command | BMad Master编排执行 |
| **任务执行者** | Subagents | 专业代理（12个角色） |
| **方法论指导** | Skills | 最佳实践和规范 |
| **工具调用** | Tools（Read/Write/Bash等） | 文件操作、命令执行 |

#### 2. 三层架构

```
用户层：触发workflow（如 /bmad:generate-prd）
  ↓
编排层：BMad Master读取Command，编排Subagents
  ↓
执行层：Subagents调用Tools，激活Skills，完成任务
  ↓
产物层：生成文档、代码、配置等产物
```

#### 3. 自包含的知识传递

BMad的一个核心创新是**Story文件系统**（我们将在3.3节详细介绍）：
- 每个workflow的输出（如PRD、架构文档）都是后续workflow的输入
- 通过文件系统实现知识在workflows之间传递
- 确保上下文完整，避免信息丢失

#### 4. 与第二章模块的对应关系

| 第二章模块 | 在BMad中的应用 | 示例 |
|-----------|---------------|------|
| **Slash Commands** | Workflow定义 | `/bmad:generate-prd` |
| **Subagents** | 专业执行代理 | Analyst, Developer, QA |
| **Skills** | 领域知识和方法论 | security-best-practices |
| **Main Agent** | BMad Master（编排器） | 读取workflow，调度subagents |
| **CLAUDE.md** | 项目约定和技术栈 | 所有agents都遵循的规范 |
| **MCP** | 外部系统集成 | GitHub, Linear, Jira |

**核心认知**：
> BMad不是一个独立的新系统，而是**对Claude Code模块系统的高级封装和最佳实践集合**。它通过精心设计的Workflows（Commands）和Subagents，实现了完整的软件开发生命周期自动化。

---

## 3.3 架构组成

### 3.3.1 四大核心模块概览

```
BMad Framework
├── core/        # 核心框架 + BMad Master agent
├── bmm/         # BMad Method (12 agents + 34 workflows)
├── bmb/         # BMad Builder (自定义解决方案构建器)
└── cis/         # Creative Intelligence (5 agents + 5 workflows)
```

### 3.3.2 Core（核心框架）

**BMad Master Agent**: 中央协调者，负责：
- 任务分解和分配
- 代理调度和协调
- 工作流状态管理
- 质量门控检查

### 3.3.3 BMM (BMad Method)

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

### 3.3.4 BMB (BMad Builder) - 自定义解决方案构建器

#### 定位与核心功能

**定位**：让用户创建自己的agents、workflows和modules的构建工具。

**核心功能**：

1. **Create Agent**：创建自定义专业领域agent
   - 支持全模块、混合、独立三种agent类型
   - 适合特定领域（法律、医疗、金融、教育等）

2. **Create Workflow**：创建自定义工作流（YAML格式）
   - 使用YAML定义workflow结构（`workflow.yaml`）
   - 自动生成配套文件（instructions.md、template.md、README.md）
   - 支持基于意图的指令（复杂流程）和规范性指令（简单配置）

3. **Create Module**：创建完整的解决方案包
   - 打包agents + workflows + 文档
   - 可分发和复用

**适用场景**：
- 扩展BMM，添加团队特定的开发工作流
- 创建行业特定的解决方案（如医疗诊断流程、金融审计流程）
- 为特定项目类型定制端到端流程

**关键理解**：
- BMad使用YAML定义工作流，实现复杂的代理编排
- YAML工作流是BMB的输出产物
- BMM自带的34个workflows也是用同样的YAML格式定义的

#### 3.3.4.1 使用BMB创建Workflow

通过BMB的`Create Workflow`功能，可以快速创建自定义工作流：

**触发方式**：
```bash
# CLI命令
bmad workflow create-workflow

# 或在BMad Builder中
*create-workflow
```

**创建流程（三阶段）**：

**阶段0：创意探索**（可选）
- 调用CIS头脑风暴工具
- 探索workflow的目标和可能性

**阶段1：规划（步骤0-3）**
```
步骤0：定义workflow的目的和目标
步骤1：定义workflow名称（kebab-case）
步骤2：选择workflow类型（开发、测试、部署、文档等）
步骤3：定义元数据（描述、触发器、输入参数）
```

**阶段2：生成（步骤4-8）**
```
步骤4：设计workflow步骤和代理编排
步骤5：生成 workflow.yaml（YAML配置）
步骤6：生成 instructions.md（执行步骤，含XML结构）
步骤7：生成 template.md（文档模板，如果是文档类workflow）
步骤8：生成支持文件（checklist.md、数据文件等）
```

**阶段3：文档和验证（步骤9-11）**
```
步骤9：生成完整的 README.md
步骤10：验证所有文件路径和引用
步骤11：测试workflow执行流程
```

**生成的文件结构**：
```
my-custom-workflow/
├── workflow.yaml           # 核心配置和元数据
├── instructions.md         # 执行步骤（带XML结构）
├── README.md              # 完整文档
├── template.md            # 文档模板（可选）
├── checklist.md           # 验证清单（可选）
└── data/                  # 支持数据文件（可选）
    ├── config.json
    └── examples.csv
```

**指令风格选择**：

BMB支持两种指令风格，可混合使用：

1. **基于意图的指令**（推荐用于复杂流程）
   ```
   示例："Guide user to define their target audience with
          specific demographics"
   适合：创意头脑风暴、需要上下文适应的复杂发现流程
   ```

2. **规范性指令**（推荐用于简单配置）
   ```
   示例："What is your target platform?
          Choose: PC, Console, Mobile, Web"
   适合：简单数据收集、合规验证、有限选项的配置
   ```

#### 3.3.4.2 Workflow YAML结构

BMB生成的workflow使用标准的YAML格式，包含以下主要部分：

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

**YAML结构说明**：

| 部分 | 说明 | 用途 |
|------|------|------|
| **name** | Workflow名称 | 标识和调用 |
| **version** | 版本号 | 版本管理 |
| **triggers** | 触发方式 | 事件触发或手动触发 |
| **inputs** | 输入参数 | 接收外部参数 |
| **stages** | 执行阶段 | 定义workflow的主要步骤 |
| **quality_gates** | 质量门控 | 在特定阶段检查质量标准 |
| **rollback** | 回滚策略 | 失败时的处理逻辑 |

**Stage配置选项**：
- `parallel`: 是否并行执行（true/false）
- `depends_on`: 依赖的前置阶段
- `steps`: 该阶段的具体步骤
- `loop`: 循环处理（如批量处理stories）
- `condition`: 条件判断（决定是否继续）

#### 3.3.4.3 工作流执行示例

使用BMB创建的workflow，可以通过命令触发执行：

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

**执行特点**：
- **串行 vs 并行**：根据stage配置，自动选择执行方式
- **依赖管理**：确保前置阶段完成后再执行后续阶段
- **质量门控**：在关键点自动检查质量标准
- **条件判断**：根据结果决定是继续还是回退
- **回滚机制**：失败时自动执行回滚策略

### 3.3.5 CIS (Creative Intelligence)

创意增强系统，包含：
- **5个创意代理**: 创意分析、头脑风暴、故事叙述等
- **5个创意工作流**: 创意生成和优化

适用场景：
- 营销文案
- 品牌故事
- 创意设计

---

## 3.4 两阶段工作流程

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

## 3.5 三种自适应轨道与使用示例

BMad根据项目复杂度，提供三种自适应轨道。用户可以让BMad **自动选择**（隐式），也可以通过命令**手动触发**（显式）特定轨道。

### 3.5.1 Track 1: Quick Flow Track（快速流程）

#### 适用场景
- Bug修复
- 小型功能添加（<1天工作量）
- 代码重构
- 性能优化

#### 流程图
```
Tech Spec → Implementation → Testing → Done
（跳过PRD和Architecture，直接技术规格）
```

#### 详细实战示例

**触发方式**（显式）:
```bash
/bmad:quick-fix "修复用户登录时的记住我功能"
```

**执行流程**:
```bash
BMad执行：

1. Analyzer Agent: 分析问题
   - 检查相关代码：auth.controller.js
   - 发现问题：cookie过期时间设置为1小时而不是30天
   - 诊断：maxAge配置错误

2. Developer Agent: 实现修复
   文件: src/auth/auth.controller.js
   ```javascript
   // 修复前
   res.cookie('remember_token', token, {
     maxAge: 3600000,  // 1小时 ❌
     httpOnly: true
   });

   // 修复后
   res.cookie('remember_token', token, {
     maxAge: 30 * 24 * 3600000,  // 30天 ✅
     httpOnly: true,
     secure: process.env.NODE_ENV === 'production'
   });
   ```

   测试文件: src/auth/auth.test.js
   ```javascript
   describe('Remember Me', () => {
     it('should set cookie with 30-day expiry', async () => {
       const res = await request(app)
         .post('/api/v1/auth/login')
         .send({ email: 'test@example.com', password: 'password', rememberMe: true });

       expect(res.headers['set-cookie'][0]).toContain('Max-Age=2592000');
     });
   });
   ```

3. QA Engineer Agent: 验证修复
   测试结果：
   ```
   ✓ 登录时选择"记住我"，cookie设置为30天
   ✓ 登录时不选择"记住我"，cookie为session级别
   ✓ 30天后cookie正确过期
   ✓ HttpOnly和Secure标记正确

   所有测试通过 ✓
   ```

总用时：3分钟
输出：Bug已修复并验证
```

### 3.5.2 Track 2: BMad Method Track（标准流程）

#### 适用场景
- 新功能开发（1-5天工作量）
- 产品迭代
- 中型项目

#### 流程图
```
Project Brief → PRD → Architecture → Stories → Implementation → Testing → Release
```

#### 详细实战示例

**触发方式**（显式）:
```bash
/bmad:feature "添加文件上传功能，支持图片和文档，最大10MB"
```

**执行流程**:

```bash
=== 阶段1：规划（15分钟）===

1. Analyst Agent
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

2. Product Manager Agent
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
   - 安全性：文件类型验证（magic number）
   ```

3. Architect Agent
   输出: docs/architecture-file-upload.md
   ```markdown
   # 文件上传架构设计

   ## API设计
   POST /api/v1/files
   - Content-Type: multipart/form-data
   - Request: { file: Binary, metadata: JSON }
   - Response: { id, url, size, type, uploadedAt }

   ## 存储方案
   - 使用AWS S3（或兼容服务）
   - 文件命名：{userId}/{timestamp}_{uuid}.{ext}
   - CDN加速：CloudFront

   ## 安全措施
   - 文件类型验证：检查magic number
   - 大小限制：前端10MB，后端11MB（容错）
   - 文件名消毒：移除特殊字符
   - 病毒扫描：ClamAV（可选）
   ```

4. Scrum Master Agent
   创建3个User Stories:
   - Story #1: 后端文件上传API
   - Story #2: 前端拖拽上传组件
   - Story #3: 文件列表显示

=== 阶段2：实施（30分钟）===

5. Developer Agent 实现Stories

   Story #1: 后端API (src/api/files.controller.js)
   ```javascript
   const multer = require('multer');
   const { S3Client, PutObjectCommand } = require('@aws-sdk/client-s3');
   const fileType = require('file-type');

   const upload = multer({
     storage: multer.memoryStorage(),
     limits: { fileSize: 10 * 1024 * 1024 }, // 10MB
   });

   router.post('/files', upload.single('file'), async (req, res) => {
     try {
       const file = req.file;

       // 验证文件类型（magic number）
       const type = await fileType.fromBuffer(file.buffer);
       const allowed = ['image/jpeg', 'image/png', 'image/gif', 'application/pdf'];
       if (!type || !allowed.includes(type.mime)) {
         return res.status(400).json({ error: 'Invalid file type' });
       }

       // 上传到S3
       const key = `${req.user.id}/${Date.now()}_${uuidv4()}.${type.ext}`;
       const command = new PutObjectCommand({
         Bucket: process.env.S3_BUCKET,
         Key: key,
         Body: file.buffer,
         ContentType: type.mime,
       });

       await s3Client.send(command);

       // 保存元数据到数据库
       const fileRecord = await File.create({
         userId: req.user.id,
         key,
         originalName: file.originalname,
         size: file.size,
         mimeType: type.mime,
       });

       res.json({
         id: fileRecord.id,
         url: `https://cdn.example.com/${key}`,
         size: file.size,
         type: type.mime,
       });
     } catch (error) {
       res.status(500).json({ error: 'Upload failed' });
     }
   });
   ```

   Story #2: 前端组件 (src/components/FileUpload.jsx)
   ```jsx
   import React, { useState, useCallback } from 'react';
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
           alert('Upload successful!');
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

6. QA Engineer Agent 测试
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

7. Security Auditor Agent 安全审查
   ```
   ✓ 文件类型验证（magic number）
   ✓ 大小限制（前后端）
   ✓ 文件名消毒
   ⚠️ 建议：添加病毒扫描
   ✓ 无SQL注入风险
   ✓ 无XSS风险

   总评：安全（建议添加病毒扫描）
   ```

8. Release Manager Agent 发布准备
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

### 3.5.3 Track 3: Enterprise Method Track（企业流程）

#### 适用场景
- 大型项目（5+天工作量）
- 企业级系统
- 需要合规性的项目
- 多团队协作

#### 流程图
```
Project Brief → PRD → Architecture → UX Design → Security Review →
DevOps Planning → Stories → Implementation → Testing → Security Audit →
Performance Testing → Release → Post-Release Monitoring
```

#### 额外代理
- **UX Designer**: 用户体验设计
- **Security Auditor**: 安全审查（规划和实施阶段）
- **DevOps Engineer**: 基础设施和CI/CD
- **Tech Writer**: 技术文档

#### 示例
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

### 3.5.4 轨道选择机制

BMad提供两种轨道选择方式：

#### 1. 自动选择（隐式/Implicit）

BMad Master会根据任务描述和代码复杂度自动选择合适的轨道：

```python
# BMad Master自动判断
def select_track(task_description, code_complexity):
    """
    自动选择合适的开发轨道

    参数:
    - task_description: 任务描述文本
    - code_complexity: 代码复杂度估算（行数、文件数等）

    返回: 轨道名称
    """
    if code_complexity < 50 and "fix" in task_description.lower():
        return "Quick Flow"
    elif code_complexity > 500 or "enterprise" in task_description.lower():
        return "Enterprise Method"
    else:
        return "BMad Method"
```

**自动选择示例**:
```bash
# 用户只提供需求，BMad自动选择轨道
> "修复登录bug"
→ BMad自动选择: Quick Flow

> "添加用户个人资料功能"
→ BMad自动选择: BMad Method

> "构建多租户SaaS平台，企业级合规"
→ BMad自动选择: Enterprise Method
```

#### 2. 手动选择（显式/Explicit）

用户可以通过特定命令显式触发某个轨道：

| 轨道 | 命令 | 用途 |
|------|------|------|
| **Quick Flow** | `/bmad:quick-fix` | 快速修复和小改动 |
| **BMad Method** | `/bmad:feature` | 标准功能开发 |
| **Enterprise Method** | `/bmad:enterprise` | 企业级大型项目 |

**手动选择示例**:
```bash
# 即使任务很小，也可以强制使用完整流程
/bmad:feature "修复登录bug"
→ 强制使用BMad Method（生成PRD、架构文档等）

# 快速原型验证，跳过完整规划
/bmad:quick-fix "添加用户个人资料"
→ 强制使用Quick Flow（快速实现，简化文档）
```

#### 3. 对比总结

| 维度 | 自动选择（隐式） | 手动选择（显式） |
|------|----------------|----------------|
| **触发方式** | 直接描述需求 | 使用特定命令 |
| **适合场景** | 大多数情况，让BMad智能判断 | 需要精确控制流程 |
| **灵活性** | 中等（依赖BMad判断） | 高（完全由用户控制） |
| **示例** | `"添加上传功能"` | `/bmad:feature "添加上传功能"` |

**最佳实践**:
- ✅ 日常开发：使用自动选择，让BMad根据任务复杂度选择
- ✅ 特殊需求：使用手动选择，比如强制使用企业流程确保合规
- ✅ 快速迭代：使用 `/bmad:quick-fix` 跳过文档生成
- ✅ 学习研究：使用 `/bmad:feature` 查看完整的开发流程

## 3.6 BMad vs 传统开发对比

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

## 3.7 BMad 最佳实践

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

## 3.8 BMad 限制与注意事项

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

## 3.9 核心要点总结

### BMad的核心价值

1. **结构化AI开发**: 不是随机生成代码，而是遵循软件工程最佳实践
2. **零上下文丢失**: Story文件系统确保每个代理都有完整的上下文
3. **质量内建**: 自动测试、安全审查、性能验证
4. **可扩展**: 支持自定义代理、工作流和质量门控
