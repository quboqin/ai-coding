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

#### 4.3.1 Constitution 与 CLAUDE.md：项目级 vs 全局配置

**核心认知**：`.speckit.constitution` 和 `~/.claude/CLAUDE.md` 本质上是同一类东西——**都是给 AI 的行为指令**（系统提示词），但作用域和专用性不同。

##### 相同之处

| 维度 | 共同特征 |
|------|---------|
| **本质** | AI 的行为指令文档 |
| **作用** | 定义 AI 的工作方式、原则、流程 |
| **格式** | Markdown 文本 |
| **效果** | 约束 AI 的输出格式和质量标准 |

##### 关键区别

| 维度 | CLAUDE.md | .speckit.constitution |
|------|-----------|----------------------|
| **位置** | `~/.claude/CLAUDE.md` | `.claude/.speckit.constitution` |
| **作用域** | 全局（所有项目） | 项目级（当前仓库） |
| **优先级** | 基础指令 | 覆盖/补充全局指令 |
| **内容** | 通用开发规范 | Spec Kit 特定流程 |
| **示例** | "Always respond in English" | "Spec-Driven Development workflow" |

##### 配置层次与加载顺序

```
Claude Code 启动时的指令加载顺序：

1. 系统内置提示词（Claude Code 默认行为）
   "我是 Claude Code，帮助用户编程..."
   ↓
2. ~/.claude/CLAUDE.md（用户全局配置）
   "Always respond in English"
   "Use TypeScript strict mode"
   ↓
3. .claude/.speckit.constitution（项目特定配置）
   "Spec-Driven Development Workflow"
   "Never write code before spec is approved"
   ↓
4. 最终行为 = 1 + 2 + 3（逐层叠加）
```

##### 实际对话示例

**场景：用户请求添加功能**

```markdown
User: "Add a login feature"

# AI 内部思考过程：
┌─────────────────────────────────────────────────┐
│ [系统] 我是 Claude Code，帮助用户编程            │
│ [CLAUDE.md] 我应该用英文回复                     │
│ [.speckit.constitution] 等等！我需要先创建 spec！ │
└─────────────────────────────────────────────────┘

# AI 实际回复：
"I'll help you add a login feature. Following Spec Kit workflow:

Step 1: Create specification
Let me create /specs/login-feature.md first...

## Overview
Add user authentication with email/password...

## User Stories
**As a** new user
**I want to** register with email and password
**So that** I can access the application

Once you approve the spec, I'll proceed with implementation."
```

**对比：没有 Constitution 的情况**

```markdown
User: "Add a login feature"

# AI 思考过程：
┌──────────────────────────────────────────┐
│ [系统] 我是 Claude Code，帮助用户编程     │
│ [CLAUDE.md] 我应该用英文回复              │
└──────────────────────────────────────────┘

# AI 实际回复：
"I'll help you add a login feature.

Let me create the authentication routes...

[直接开始写代码]
```

##### 配置内容对比

**CLAUDE.md（通用开发助手）**

```markdown
# ~/.claude/CLAUDE.md

Always respond in English

# General Coding Standards
- Use TypeScript strict mode
- Write unit tests for all functions
- Follow ESLint rules
- Prefer composition over inheritance

# Code Review Checklist
- Security vulnerabilities (OWASP Top 10)
- Performance issues
- Code duplication
- Error handling
```

**特点**：
- ✅ 适用于所有项目类型
- ✅ 通用的代码规范
- ✅ 基础的工作原则

**.speckit.constitution（Spec Kit 专用）**

```markdown
# .claude/.speckit.constitution

You are a Spec Kit assistant following these principles:

## Spec-Driven Development Workflow

### Phase 1: Specification First
**NEVER write code before spec is approved**
1. Always create/update spec in /specs/ directory
2. Use template: problem → solution → API → tests
3. Wait for user approval before proceeding

### Phase 2: Implementation
1. Reference spec file in all commits
2. Update spec if implementation differs
3. Run spec validation after changes
4. Use TDD: write tests before implementation

## Quality Gates
Before moving to next phase, verify:
- [ ] Spec exists and is approved
- [ ] Code matches spec exactly
- [ ] Tests cover all spec requirements
- [ ] Coverage > 80%
- [ ] All tests pass

## Constitution Compliance
All code must follow project constitution at /specs/constitution.md
```

**特点**：
- ✅ 专门为 Spec Kit 工作流设计
- ✅ 强制"规格优先"流程
- ✅ 包含 Spec Kit 特定的质量门控

##### 使用建议

**方案1：只用 CLAUDE.md（适合个人/小团队）**

```bash
# ~/.claude/CLAUDE.md
Always respond in English
Use TypeScript strict mode
Write tests for all functions
Prefer async/await over callbacks
```

**优点**：
- 简单直接
- 一处配置，全局生效
- 适合个人或小团队的通用规范

**缺点**：
- 缺乏项目特定的流程控制
- 所有项目使用相同规范

**方案2：CLAUDE.md + .speckit.constitution（推荐）**

```bash
# ~/.claude/CLAUDE.md（通用规范）
Always respond in English
Follow company coding standards
Use TypeScript/Jest

# project/.claude/.speckit.constitution（项目流程）
Spec-Driven Development workflow
Quality gates: spec → approval → code → validation
Project-specific conventions
```

**优点**：
- 通用规范 + 项目流程，清晰分离
- 适合中大型团队
- 不同项目可以有不同的流程约束

**实际效果**：

```markdown
# 项目A（使用 Spec Kit）
CLAUDE.md + .speckit.constitution
→ 强制规格驱动开发

# 项目B（普通项目）
CLAUDE.md only
→ 标准开发流程

# 项目C（使用 BMad）
CLAUDE.md + BMad workflows
→ AI 敏捷开发流程
```

##### 常见问题

**Q1: 两者会冲突吗？**

A: 不会。`.speckit.constitution` 会补充或覆盖 `CLAUDE.md` 的相关部分。

```markdown
# CLAUDE.md
Write tests for all functions

# .speckit.constitution
Use TDD: write tests BEFORE implementation

# 最终行为
AI 会先写测试，再写实现（.speckit.constitution 更具体）
```

**Q2: 需要两者都用吗？**

A: 看项目规模：
- **小项目/个人**：只用 CLAUDE.md
- **团队项目**：CLAUDE.md（通用） + Constitution（项目特定）
- **企业级**：CLAUDE.md（公司规范） + Constitution（项目流程） + Hooks（自动化）

**Q3: Constitution 可以不用 Spec Kit 吗？**

A: 可以！Constitution 的概念可以用在任何 AI 编程工具：

```markdown
# .claude/project-rules.md（自定义名称）
- 在 Claude Code 中，可以用任何名称的 Markdown 文件
- 可以在项目根目录或 .claude/ 目录
- AI 会读取并遵循其中的指令
```

##### 核心要点

> **`.speckit.constitution` = 项目专用的 `CLAUDE.md`**
>
> 它是专门为 Spec Kit 工作流定制的"宪法"，强制执行规格驱动开发流程。

**关键认知**：
1. 本质相同：都是 AI 提示词
2. 作用域不同：全局 vs 项目级
3. 相互补充：层层叠加，不会冲突
4. 灵活使用：根据项目规模选择配置方式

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

