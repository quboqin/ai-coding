# 第五章：团队定制化流程：从脚手架到部署

[← 上一章：Spec Kit](04-spec-kit.md) | [返回目录](../README.md) | [下一章：Codex对比 →](06-codex.md)

---

## 本章概览

在前面的章节中，我们学习了BMad和Spec Kit这两个成熟的框架。但实际项目中，每个团队都有自己独特的需求、技术栈和工作流程。本章将教你如何：

1. **参考和对比**现有解决方案（BMad vs Spec Kit）
2. **实战重点**：从零实现完整的Project Scaffolding自动化
3. 根据团队规模定制开发流程
4. 集成到CI/CD pipeline

---

## 5.1 参考解决方案对比分析

在定制团队流程前，让我们先理解BMad和Spec Kit各自的核心理念，从中吸取精华。

### 5.1.1 BMad的核心理念

**"AI不应只是代码生成器，而应是完整的开发团队"**

**关键创新**:
- ✅ **专业分工**：12+专业代理各司其职
- ✅ **Story文件系统**：零上下文丢失
- ✅ **两阶段流程**：规划与实施分离
- ✅ **自适应轨道**：根据复杂度选择流程

**适合场景**:
- 需要完整文档的项目
- 多角色协同的复杂项目
- 企业级治理需求

**学习要点**:
```
从BMad学到什么？
├─ 规划先于代码（Planning before Coding）
├─ 专业化代理设计（Specialized Agents）
└─ 质量门控检查点（Quality Gates）
```

### 5.1.2 Spec Kit的核心理念

**"意图是真理的源泉，代码只是意图的实现"**

**关键创新**:
- ✅ **规格稳定性**：规格是契约，代码可重写
- ✅ **渐进式明确**：从高层次到具体
- ✅ **工具无关**：支持11+ AI工具
- ✅ **简单易学**：4个命令即可上手

**适合场景**:
- 需求明确的中小型项目
- 追求简单性的团队
- 使用多种AI工具

**学习要点**:
```
从Spec Kit学到什么？
├─ Constitution系统（项目治理）
├─ 四阶段线性流程（清晰明确）
└─ TDD强制执行（质量保证）
```

### 5.1.3 两者结合的可能性

**混合策略**:

```
Phase 1: 规格定义（借鉴Spec Kit）
├─ 使用 Constitution 定义项目原则
├─ 使用 Specify 定义功能规格
└─ 使用 Plan 制定技术方案

Phase 2: 实施（借鉴BMad）
├─ 使用专业代理（Architect, Developer, QA）
├─ 使用Story文件系统（零上下文丢失）
└─ 使用质量门控（每个阶段验证）

Phase 3: 持续改进
├─ 收集反馈
└─ 优化流程
```

---

## 5.2 Project Scaffolding 自动化 ⭐

这是本章的**核心重点**。在开始任何项目前，我们通常需要：

1. 选择前后端技术栈
2. 初始化项目结构
3. 安装依赖包
4. 配置Git仓库
5. 搭建测试环境
6. 配置CI/CD

传统做法是写一个CLI工具，但现在我们可以用Claude Code的Skill和Command来实现！

### 5.2.1 设计目标

**功能需求**:
- ✅ 支持多种技术栈（前端：Next.js/React/Vue，后端：Express/FastAPI/Django）
- ✅ 交互式选择（技术栈、数据库、测试框架等）
- ✅ 自动生成项目结构
- ✅ 自动安装依赖
- ✅ Git初始化（包括.gitignore、README）
- ✅ 测试环境搭建
- ✅ CI/CD配置（GitHub Actions）

**工作流程**:
```
用户: /scaffold-project
    ↓
Command: 交互式问答（技术栈选择）
    ↓
Skill: 执行scaffolding逻辑
    ↓
输出: 完整的项目结构 + 配置文件
```

---

### 5.2.2 完整Skill实现

创建文件: `~/.claude/skills/project-scaffolding/SKILL.md`

```markdown
---
name: project-scaffolding
description: 自动搭建项目脚手架，支持多种技术栈，包括项目结构、依赖安装、Git初始化、测试和CI/CD配置
---

# Project Scaffolding Skill

当用户请求创建新项目或初始化项目结构时，激活此技能。

## 支持的技术栈

### 前端
- **Next.js** (React框架，推荐用于全栈应用)
- **React** (单页应用，使用Vite)
- **Vue 3** (渐进式框架，使用Vite)

### 后端
- **Express** (Node.js，轻量级)
- **FastAPI** (Python，现代高性能)
- **Django** (Python，全功能框架)

### 数据库
- **PostgreSQL** (关系型，推荐)
- **MongoDB** (文档型)
- **SQLite** (轻量级，开发用)

### 测试框架
- **Jest** (JavaScript/TypeScript)
- **Vitest** (Vite项目)
- **Pytest** (Python)

### CI/CD
- **GitHub Actions** (推荐)
- **GitLab CI**
- **无** (手动部署)

---

## 执行流程

### 1. 收集项目配置

从用户输入中提取或询问以下信息：

```javascript
{
  projectName: "my-awesome-app",
  projectType: "fullstack", // fullstack, frontend, backend
  frontend: "nextjs",       // nextjs, react, vue, none
  backend: "express",       // express, fastapi, django, none
  database: "postgresql",   // postgresql, mongodb, sqlite, none
  testing: "jest",          // jest, vitest, pytest
  cicd: "github-actions",   // github-actions, gitlab-ci, none
  features: {
    authentication: true,
    api: true,
    typescript: true,
    docker: true
  }
}
```

### 2. 创建项目结构

根据配置生成项目结构：

#### 全栈项目结构 (Next.js + Express + PostgreSQL)

```
project-name/
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── deploy.yml
├── client/                    # Next.js前端
│   ├── src/
│   │   ├── app/
│   │   │   ├── layout.tsx
│   │   │   ├── page.tsx
│   │   │   └── api/          # API routes
│   │   ├── components/
│   │   │   ├── ui/
│   │   │   └── features/
│   │   ├── lib/
│   │   │   ├── api.ts
│   │   │   └── utils.ts
│   │   └── styles/
│   ├── public/
│   ├── tests/
│   │   ├── unit/
│   │   ├── integration/
│   │   └── e2e/
│   ├── package.json
│   ├── tsconfig.json
│   ├── next.config.js
│   └── .env.example
├── server/                    # Express后端
│   ├── src/
│   │   ├── config/
│   │   │   └── database.ts
│   │   ├── models/
│   │   │   └── User.ts
│   │   ├── routes/
│   │   │   ├── index.ts
│   │   │   └── users.ts
│   │   ├── middleware/
│   │   │   ├── auth.ts
│   │   │   └── errorHandler.ts
│   │   ├── services/
│   │   │   └── userService.ts
│   │   ├── utils/
│   │   │   └── logger.ts
│   │   └── index.ts
│   ├── tests/
│   │   ├── unit/
│   │   └── integration/
│   ├── package.json
│   ├── tsconfig.json
│   └── .env.example
├── database/
│   ├── migrations/
│   ├── seeds/
│   └── schema.sql
├── docker/
│   ├── Dockerfile.client
│   ├── Dockerfile.server
│   └── docker-compose.yml
├── docs/
│   ├── architecture.md
│   ├── api.md
│   └── setup.md
├── scripts/
│   ├── setup.sh
│   ├── test.sh
│   └── deploy.sh
├── .gitignore
├── .env.example
├── README.md
├── package.json              # 根目录（workspace）
└── tsconfig.json
```

### 3. 生成核心文件

#### 3.1 根目录 package.json (Workspace)

```json
{
  "name": "{{projectName}}",
  "version": "1.0.0",
  "private": true,
  "workspaces": [
    "client",
    "server"
  ],
  "scripts": {
    "dev": "concurrently \"npm run dev:client\" \"npm run dev:server\"",
    "dev:client": "npm run dev --workspace=client",
    "dev:server": "npm run dev --workspace=server",
    "build": "npm run build --workspaces",
    "test": "npm run test --workspaces",
    "test:watch": "npm run test:watch --workspaces",
    "lint": "npm run lint --workspaces",
    "format": "prettier --write \"**/*.{js,jsx,ts,tsx,json,md}\"",
    "docker:up": "docker-compose up -d",
    "docker:down": "docker-compose down",
    "setup": "npm install && npm run setup --workspaces"
  },
  "devDependencies": {
    "concurrently": "^8.2.0",
    "prettier": "^3.0.0"
  }
}
```

#### 3.2 客户端 package.json (Next.js)

```json
{
  "name": "{{projectName}}-client",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "next dev",
    "build": "next build",
    "start": "next start",
    "test": "jest",
    "test:watch": "jest --watch",
    "lint": "next lint",
    "type-check": "tsc --noEmit"
  },
  "dependencies": {
    "next": "^14.0.0",
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "axios": "^1.6.0"
  },
  "devDependencies": {
    "@types/node": "^20.0.0",
    "@types/react": "^18.2.0",
    "typescript": "^5.0.0",
    "@testing-library/react": "^14.0.0",
    "@testing-library/jest-dom": "^6.0.0",
    "jest": "^29.0.0",
    "jest-environment-jsdom": "^29.0.0",
    "eslint": "^8.0.0",
    "eslint-config-next": "^14.0.0"
  }
}
```

#### 3.3 服务端 package.json (Express + TypeScript)

```json
{
  "name": "{{projectName}}-server",
  "version": "1.0.0",
  "private": true,
  "scripts": {
    "dev": "nodemon --exec ts-node src/index.ts",
    "build": "tsc",
    "start": "node dist/index.js",
    "test": "jest",
    "test:watch": "jest --watch",
    "test:coverage": "jest --coverage",
    "lint": "eslint src --ext .ts",
    "format": "prettier --write \"src/**/*.ts\"",
    "db:migrate": "npx prisma migrate dev",
    "db:seed": "npx prisma db seed"
  },
  "dependencies": {
    "express": "^4.18.0",
    "cors": "^2.8.5",
    "dotenv": "^16.0.0",
    "pg": "^8.11.0",
    "prisma": "^5.0.0",
    "@prisma/client": "^5.0.0"
  },
  "devDependencies": {
    "@types/express": "^4.17.0",
    "@types/node": "^20.0.0",
    "@types/cors": "^2.8.0",
    "typescript": "^5.0.0",
    "ts-node": "^10.9.0",
    "nodemon": "^3.0.0",
    "jest": "^29.0.0",
    "@types/jest": "^29.0.0",
    "ts-jest": "^29.0.0",
    "supertest": "^6.3.0",
    "@types/supertest": "^2.0.0",
    "eslint": "^8.0.0",
    "@typescript-eslint/parser": "^6.0.0",
    "@typescript-eslint/eslint-plugin": "^6.0.0"
  }
}
```

#### 3.4 .gitignore

```
# Dependencies
node_modules/
/.pnp
.pnp.js

# Testing
/coverage
*.lcov

# Production
/build
/dist
.next/
out/

# Misc
.DS_Store
*.pem

# Debug
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Local env files
.env
.env*.local

# IDE
.vscode/
.idea/
*.swp
*.swo

# Database
*.db
*.sqlite

# Docker
docker-compose.override.yml
```

#### 3.5 README.md

```markdown
# {{projectName}}

> {{description}}

## 技术栈

**前端**:
- Next.js 14
- React 18
- TypeScript
- Tailwind CSS

**后端**:
- Express
- TypeScript
- PostgreSQL
- Prisma ORM

**测试**:
- Jest
- React Testing Library
- Supertest

**DevOps**:
- Docker
- GitHub Actions

---

## 快速开始

### 前置要求

- Node.js >= 18
- PostgreSQL >= 14
- Docker (可选)

### 安装

\`\`\`bash
# 克隆仓库
git clone <repo-url>
cd {{projectName}}

# 安装依赖
npm install

# 配置环境变量
cp .env.example .env
# 编辑 .env 文件

# 数据库迁移
npm run db:migrate

# 启动开发服务器
npm run dev
\`\`\`

### 使用Docker

\`\`\`bash
# 启动所有服务
docker-compose up -d

# 查看日志
docker-compose logs -f

# 停止服务
docker-compose down
\`\`\`

---

## 项目结构

\`\`\`
{{projectName}}/
├── client/          # Next.js前端
├── server/          # Express后端
├── database/        # 数据库迁移和种子
├── docker/          # Docker配置
├── docs/            # 文档
└── scripts/         # 脚本
\`\`\`

---

## 开发指南

### 运行测试

\`\`\`bash
# 运行所有测试
npm test

# Watch模式
npm run test:watch

# 覆盖率报告
npm run test:coverage
\`\`\`

### 代码检查

\`\`\`bash
# Linting
npm run lint

# 格式化
npm run format

# 类型检查
npm run type-check
\`\`\`

### 数据库

\`\`\`bash
# 创建迁移
npx prisma migrate dev --name migration_name

# 重置数据库
npx prisma migrate reset

# 打开Prisma Studio
npx prisma studio
\`\`\`

---

## 部署

### 环境变量

在生产环境中设置以下环境变量：

- `DATABASE_URL`: PostgreSQL连接字符串
- `NODE_ENV`: production
- `PORT`: 服务器端口（默认3000）
- `JWT_SECRET`: JWT签名密钥

### GitHub Actions

项目已配置GitHub Actions进行CI/CD：

- `.github/workflows/ci.yml`: 运行测试和linting
- `.github/workflows/deploy.yml`: 自动部署到生产

---

## API文档

查看 [API文档](docs/api.md) 了解可用端点。

---

## 贡献

欢迎贡献！请阅读 [贡献指南](CONTRIBUTING.md)。

---

## 许可证

MIT License
\`\`\`

#### 3.6 GitHub Actions CI配置

`.github/workflows/ci.yml`:

```yaml
name: CI

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]

jobs:
  test:
    runs-on: ubuntu-latest

    services:
      postgres:
        image: postgres:14
        env:
          POSTGRES_PASSWORD: postgres
          POSTGRES_DB: test_db
        options: >-
          --health-cmd pg_isready
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5
        ports:
          - 5432:5432

    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'

      - name: Install dependencies
        run: npm install

      - name: Lint
        run: npm run lint

      - name: Type check
        run: npm run type-check --workspaces

      - name: Run tests
        run: npm test
        env:
          DATABASE_URL: postgresql://postgres:postgres@localhost:5432/test_db

      - name: Build
        run: npm run build

      - name: Upload coverage
        uses: codecov/codecov-action@v3
        with:
          files: ./coverage/lcov.info
```

### 4. 执行步骤

当被调用时，按以下顺序执行：

#### Step 1: 验证目录

```bash
# 检查目标目录是否存在
if [ -d "{{projectName}}" ]; then
  echo "⚠️  目录已存在: {{projectName}}"
  echo "请选择其他名称或删除现有目录"
  exit 1
fi
```

#### Step 2: 创建目录结构

```bash
mkdir -p {{projectName}}
cd {{projectName}}

# 创建所有必要的目录
mkdir -p client/src/{app,components,lib,styles,tests}
mkdir -p server/src/{config,models,routes,middleware,services,utils,tests}
mkdir -p database/{migrations,seeds}
mkdir -p docker
mkdir -p docs
mkdir -p scripts
mkdir -p .github/workflows
```

#### Step 3: 生成所有配置文件

```bash
# 使用Write工具创建每个文件
# 例如：
Write: package.json (根目录)
Write: client/package.json
Write: server/package.json
Write: .gitignore
Write: README.md
Write: .github/workflows/ci.yml
... (所有配置文件)
```

#### Step 4: 初始化Git

```bash
git init
git add .
git commit -m "Initial commit: project scaffolding

Generated with Claude Code project-scaffolding skill

Tech stack:
- Frontend: {{frontend}}
- Backend: {{backend}}
- Database: {{database}}
- Testing: {{testing}}
- CI/CD: {{cicd}}"
```

#### Step 5: 安装依赖（可选）

```bash
echo "📦 安装依赖..."
npm install

echo "✅ 项目创建完成！"
echo ""
echo "下一步："
echo "1. cd {{projectName}}"
echo "2. 配置环境变量：cp .env.example .env"
echo "3. 启动开发服务器：npm run dev"
```

---

## 使用示例

### 示例1：Next.js + Express 全栈应用

```
用户：帮我搭建一个全栈项目脚手架

AI激活 project-scaffolding skill：

📋 项目配置：
- 项目名称：my-saas-app
- 项目类型：全栈应用
- 前端：Next.js 14 + TypeScript
- 后端：Express + TypeScript
- 数据库：PostgreSQL + Prisma
- 测试：Jest
- CI/CD：GitHub Actions
- 功能：认证、API、Docker

🏗️  创建项目结构...
✓ 目录结构创建完成
✓ 配置文件生成完成
✓ Git仓库初始化完成
✓ README和文档创建完成

📦 安装依赖...
✓ 客户端依赖安装完成
✓ 服务端依赖安装完成

✅ 项目 'my-saas-app' 创建成功！

下一步：
1. cd my-saas-app
2. 配置 .env 文件
3. npm run dev
```

### 示例2：纯前端应用（React + Vite）

```
用户：创建一个React前端项目

AI：
📋 项目配置：
- 项目名称：my-react-app
- 项目类型：前端应用
- 框架：React + Vite + TypeScript
- 测试：Vitest
- CI/CD：GitHub Actions

🏗️  创建项目结构...
✓ 单一目录结构（无client/server分离）
✓ Vite配置完成
✓ 测试配置完成
✓ Git初始化完成

✅ 项目创建完成！
```

### 示例3：FastAPI后端服务

```
用户：搭建一个Python后端API服务

AI：
📋 项目配置：
- 项目名称：my-api-service
- 项目类型：后端服务
- 框架：FastAPI + Python 3.11
- 数据库：PostgreSQL
- ORM：SQLAlchemy
- 测试：Pytest
- CI/CD：GitHub Actions

🏗️  创建项目结构...
✓ Python项目结构
✓ requirements.txt
✓ Docker配置
✓ 测试配置
✓ Git初始化

✅ 项目创建完成！
```

---

## 技术栈变体支持

### Frontend变体

#### Next.js (推荐全栈)
- App Router (Next.js 14+)
- TypeScript
- Tailwind CSS
- 自动API routes

#### React + Vite
- Vite 5
- React Router v6
- TypeScript
- Vitest

#### Vue 3 + Vite
- Composition API
- Vue Router v4
- TypeScript
- Vitest

### Backend变体

#### Express (Node.js)
- TypeScript
- Prisma ORM
- JWT认证
- Express Validator

#### FastAPI (Python)
- Python 3.11+
- SQLAlchemy
- Pydantic
- Alembic migrations

#### Django (Python)
- Django 5.x
- Django REST Framework
- PostgreSQL
- Celery (异步任务)

---

## 注意事项

1. **环境检查**: 确保Node.js/Python版本符合要求
2. **数据库**: PostgreSQL需要提前安装
3. **依赖安装**: 可能需要几分钟
4. **Git初始化**: 自动创建.gitignore和初始commit
5. **环境变量**: 记得配置.env文件

---

## 扩展性

此skill可以轻松扩展支持：
- 更多前端框架（Svelte, Solid, Angular）
- 更多后端框架（NestJS, Koa, Flask）
- GraphQL支持
- 微服务架构
- Kubernetes配置
- Terraform脚本

---

## 相关命令

配合使用 `/scaffold-project` 命令获得最佳体验。
```

---

### 5.2.3 Command实现

创建文件: `~/.claude/commands/scaffold-project.md`

```markdown
# 交互式项目脚手架

这个命令会引导你通过一系列问题创建一个完整的项目脚手架。

请按照以下步骤操作：

## Step 1: 收集项目信息

首先，询问用户以下问题：

1. **项目名称**（必填）
   - 提示："请输入项目名称（小写，使用连字符）："
   - 验证：只允许小写字母、数字和连字符
   - 示例：my-awesome-app

2. **项目类型**
   - 提示："选择项目类型："
   - 选项：
     a) 全栈应用（Frontend + Backend）
     b) 纯前端应用
     c) 纯后端服务
   - 默认：a

3. **前端框架**（如果选择全栈或前端）
   - 提示："选择前端框架："
   - 选项：
     a) Next.js 14（推荐，React全栈框架）
     b) React + Vite（单页应用）
     c) Vue 3 + Vite（渐进式框架）
     d) 无前端
   - 默认：a

4. **后端框架**（如果选择全栈或后端）
   - 提示："选择后端框架："
   - 选项：
     a) Express（Node.js，轻量）
     b) FastAPI（Python，高性能）
     c) Django（Python，全功能）
     d) 无后端
   - 默认：a

5. **数据库**
   - 提示："选择数据库："
   - 选项：
     a) PostgreSQL（推荐，生产级）
     b) MongoDB（文档型）
     c) SQLite（轻量，开发用）
     d) 无数据库
   - 默认：a

6. **测试框架**
   - 提示："选择测试框架："
   - 选项：
     a) Jest（JavaScript/TypeScript）
     b) Vitest（Vite项目）
     c) Pytest（Python）
   - 默认：根据技术栈自动选择

7. **额外功能**
   - 提示："需要以下功能吗？（多选，用逗号分隔）"
   - 选项：
     a) 用户认证（JWT/Session）
     b) API文档（OpenAPI/Swagger）
     c) Docker支持
     d) CI/CD（GitHub Actions）
     e) TypeScript（如适用）
   - 默认：c,d,e

8. **项目描述**（可选）
   - 提示："简短描述项目（可选）："
   - 示例：A modern SaaS application for team collaboration

## Step 2: 确认配置

显示收集到的所有信息，让用户确认：

```
📋 项目配置摘要

项目名称：my-awesome-app
项目类型：全栈应用
前端：Next.js 14 + TypeScript
后端：Express + TypeScript
数据库：PostgreSQL + Prisma
测试：Jest
额外功能：
  ✓ Docker支持
  ✓ GitHub Actions CI/CD
  ✓ TypeScript

确认配置并创建项目？(y/n)
```

## Step 3: 执行Scaffolding

如果用户确认（y），执行以下操作：

1. **激活 project-scaffolding skill**
   ```
   使用project-scaffolding skill，配置如下：
   {
     projectName: "{{用户输入的项目名}}",
     projectType: "{{选择的类型}}",
     frontend: "{{选择的前端}}",
     backend: "{{选择的后端}}",
     database: "{{选择的数据库}}",
     testing: "{{选择的测试框架}}",
     features: {{额外功能}}
   }
   ```

2. **显示进度**
   ```
   🏗️  创建项目结构...
   ✓ 目录创建完成
   ✓ 配置文件生成完成
   ✓ Git初始化完成
   ✓ README创建完成

   📦 安装依赖...
   ✓ 客户端依赖安装完成
   ✓ 服务端依赖安装完成

   ✅ 项目创建成功！
   ```

3. **提供下一步指引**
   ```
   🎉 项目 '{{projectName}}' 已创建！

   下一步：
   1. cd {{projectName}}
   2. 配置环境变量：
      cp .env.example .env
      # 编辑 .env 文件，设置数据库连接等
   3. 启动开发服务器：
      npm run dev
   4. 访问应用：
      - 前端：http://localhost:3000
      - 后端：http://localhost:3001
      - 文档：http://localhost:3001/docs

   📚 更多信息请查看 README.md
   ```

## Step 4: 错误处理

如果出现错误：

- **目录已存在**: 提示用户选择其他名称
- **依赖安装失败**: 提供手动安装命令
- **Git初始化失败**: 提供手动初始化步骤

---

## 使用示例

```bash
用户: /scaffold-project

AI: 让我帮你创建项目脚手架！

请输入项目名称（小写，使用连字符）：
用户: my-saas-app

AI: 选择项目类型：
a) 全栈应用（Frontend + Backend）
b) 纯前端应用
c) 纯后端服务
用户: a

AI: 选择前端框架：
a) Next.js 14（推荐）
b) React + Vite
c) Vue 3 + Vite
用户: a

AI: 选择后端框架：
a) Express（推荐）
b) FastAPI
c) Django
用户: a

... (继续问答)

AI: 📋 项目配置摘要

项目名称：my-saas-app
项目类型：全栈应用
前端：Next.js 14 + TypeScript
后端：Express + TypeScript
数据库：PostgreSQL + Prisma
测试：Jest
额外功能：
  ✓ 用户认证
  ✓ Docker支持
  ✓ GitHub Actions CI/CD
  ✓ TypeScript

确认配置并创建项目？(y/n)

用户: y

AI: 🏗️  创建项目中...

[... 执行过程 ...]

AI: ✅ 项目创建成功！

[... 下一步指引 ...]
```

---

## 参数模式（高级）

也可以直接传递参数跳过交互：

```bash
/scaffold-project --name=my-app --type=fullstack --frontend=nextjs --backend=express --db=postgresql
```

---

## 注意事项

- 此命令会创建新目录，确保目标位置合适
- 依赖安装可能需要几分钟
- 首次运行建议使用交互模式熟悉选项
- 配置会保存在 `.claude-scaffold-config.json` 便于复用
```

---

### 5.2.4 使用指南

#### 安装

```bash
# 1. 复制Skill文件
mkdir -p ~/.claude/skills/project-scaffolding
# 将SKILL.md内容保存到上述路径

# 2. 复制Command文件
mkdir -p ~/.claude/commands
# 将scaffold-project.md保存到上述路径

# 3. 验证安装
claude --skills  # 应该看到 project-scaffolding
claude --commands  # 应该看到 scaffold-project
```

#### 第一次使用

```bash
# 启动Claude Code
claude

# 执行命令
> /scaffold-project

# 按照提示回答问题
# AI会自动创建完整的项目结构
```

#### 真实使用案例

**案例1：创建SaaS应用**

```bash
> /scaffold-project

项目名称：task-manager-saas
项目类型：a (全栈)
前端：a (Next.js)
后端：a (Express)
数据库：a (PostgreSQL)
额外功能：a,c,d (认证、Docker、CI/CD)

结果：
✅ 完整的SaaS应用脚手架
✅ 用户认证系统
✅ Docker配置
✅ GitHub Actions CI/CD
✅ 完整的测试配置
```

**案例2：创建API服务**

```bash
> /scaffold-project

项目名称：payment-api
项目类型：c (纯后端)
后端：b (FastAPI)
数据库：a (PostgreSQL)
额外功能：b,c,d (API文档、Docker、CI/CD)

结果：
✅ FastAPI服务
✅ 自动生成的OpenAPI文档
✅ Docker容器化
✅ CI/CD pipeline
```

---

## 5.3 不同规模团队的流程建议

根据团队规模，定制不同的开发流程：

### 5.3.1 个人开发者（1人）

**推荐配置**:
```
工具：Gemini CLI (免费) + VSCode
框架：使用 project-scaffolding 快速开始
流程：Vibe Coding (快速迭代)
```

**工作流程**:
```
1. /scaffold-project → 创建项目
2. 快速开发功能 (Gemini CLI辅助)
3. 手动测试
4. 部署到Vercel/Netlify (免费)
```

### 5.3.2 小团队（2-5人）

**推荐配置**:
```
工具：Claude Code + Spec Kit
框架：project-scaffolding + Spec Kit四阶段
MCP：github + ai-testing + context7
```

**工作流程**:
```
1. /scaffold-project → 初始化项目
2. /speckit.constitution → 定义团队规范
3. 对每个功能：
   - /speckit.specify → 规格定义
   - /speckit.plan → 技术规划
   - /speckit.tasks → 任务分解
   - /speckit.implement → AI实现
4. Code review (人工 + AI)
5. 部署
```

### 5.3.3 中型团队（6-20人）

**推荐配置**:
```
工具：Claude Code + BMad Method
框架：project-scaffolding + BMad轨道系统
MCP：github + linear + ai-testing + playwright
CI/CD：GitHub Actions自动化
```

**工作流程**:
```
1. /scaffold-project → 标准化项目结构
2. /bmad:feature → 新功能开发
   - 自动选择轨道(Quick/Method/Enterprise)
   - 多代理协同(PM + Architect + Developer + QA)
3. 自动化测试和部署
4. Linear集成跟踪进度
```

### 5.3.4 大型团队（20+人）

**推荐配置**:
```
工具：BMad Enterprise + Claude Code + GitHub Copilot
框架：project-scaffolding + BMad Enterprise Track
MCP：github + linear + jira + ai-testing + security
治理：强制Constitution + 多级审批
```

**工作流程**:
```
1. /scaffold-project --template=enterprise
2. /bmad:enterprise-project
   - Analyst → 市场研究
   - PM → PRD
   - Architect → 架构设计
   - UX Designer → 用户体验
   - Security Auditor → 安全威胁建模
   - DevOps → 基础设施规划
3. Epic分解 → Stories
4. 多Sprint实施
5. 综合测试(Unit + Integration + E2E + Security)
6. 灰度发布
```

---

## 5.4 流程自动化实践

### 5.4.1 Pre-commit Hooks

```bash
# .claude/hooks/pre-commit.sh
#!/bin/bash

echo "🔍 运行pre-commit检查..."

# 1. Linting
npm run lint
if [ $? -ne 0 ]; then
    echo "❌ Linting失败"
    exit 1
fi

# 2. 类型检查
npm run type-check
if [ $? -ne 0 ]; then
    echo "❌ 类型检查失败"
    exit 1
fi

# 3. 单元测试
npm test -- --bail --findRelatedTests
if [ $? -ne 0 ]; then
    echo "❌ 测试失败"
    exit 1
fi

# 4. 检查是否有未提交的大文件
large_files=$(git diff --cached --name-only | xargs -I {} du -h {} | awk '$1 ~ /M$/ {print $2}')
if [ -n "$large_files" ]; then
    echo "⚠️  检测到大文件："
    echo "$large_files"
    echo "请使用Git LFS或删除这些文件"
    exit 1
fi

echo "✅ Pre-commit检查通过"
```

### 5.4.2 CI/CD Pipeline

参考前面生成的 `.github/workflows/ci.yml`

### 5.4.3 自动化部署

```yaml
# .github/workflows/deploy.yml
name: Deploy

on:
  push:
    branches: [ main ]
  workflow_dispatch:

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'

      - name: Install dependencies
        run: npm install

      - name: Build
        run: npm run build
        env:
          DATABASE_URL: ${{ secrets.DATABASE_URL }}

      - name: Deploy to Vercel
        run: vercel --prod
        env:
          VERCEL_TOKEN: ${{ secrets.VERCEL_TOKEN }}
          VERCEL_ORG_ID: ${{ secrets.VERCEL_ORG_ID }}
          VERCEL_PROJECT_ID: ${{ secrets.VERCEL_PROJECT_ID }}
```

---

## 5.5 核心要点总结

### 本章学到了什么？

1. ✅ **参考BMad和Spec Kit**的核心理念
2. ✅ **完整实现project-scaffolding** Skill和Command
3. ✅ 根据团队规模定制流程
4. ✅ 流程自动化（Hooks + CI/CD）

### Project Scaffolding的价值

- 🚀 **节省时间**：从几小时减少到几分钟
- 🎯 **标准化**：团队使用统一的项目结构
- 📚 **最佳实践**：内置测试、CI/CD、Docker
- 🔄 **可复用**：一次编写，多次使用

### 下一步行动

1. **立即可用**：复制Skill和Command到你的Claude Code
2. **定制化**：根据团队技术栈调整模板
3. **扩展**：添加更多技术栈支持
4. **分享**：将你的配置分享给团队

---

[← 上一章：Spec Kit](04-spec-kit.md) | [返回目录](../README.md) | [下一章：Codex对比 →](06-codex.md)
