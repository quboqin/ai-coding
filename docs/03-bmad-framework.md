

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
