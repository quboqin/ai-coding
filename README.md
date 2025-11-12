# AI 编程工具完全指南 🚀

> **Claude Code、Codex、Gemini CLI 与现代 AI 开发工作流完全指南**
>
> 最后更新：2025年11月12日

---

## 📚 关于本指南

本指南深入探讨现代AI编程工具的演进、架构和最佳实践，帮助开发者和团队充分利用AI提升开发效率和代码质量。

### 为什么需要这份指南？

- 🎯 **系统化理解**: 从工具对比到框架深度，建立完整的AI编程知识体系
- 🛠️ **实战导向**: 包含大量配置示例、代码案例和最佳实践
- 🔄 **框架对比**: 深入对比BMad、Spec Kit等主流框架
- 📦 **资源汇总**: 精选的开源工具、MCP servers、插件市场
- 🎓 **团队定制**: 从零开始构建适合团队的AI开发流程

---

## 📖 文档导航

### 第一部分：理论与对比

#### [第1章：CLI工具 vs IDE插件：AI编程工具的演进](docs/01-cli-vs-ide.md)
- CLI工具崛起的背后逻辑
- 工作流范式转变：从Copilot到Spec-Driven Development
- 配对使用最佳实践
- 工具选择指南

**适合读者**: 所有开发者，特别是正在选择AI编程工具的团队

**阅读时间**: 25分钟

**核心要点**:
- ✅ CLI工具的三大优势：模型能力、自主性、CI/CD集成
- ✅ 工作流三阶段：补全 → Vibe Coding → Spec-Driven
- ✅ 推荐组合：Cursor + Claude Code

---

#### [第2章：Claude Code 模块系统深度解析](docs/02-claude-code-modules.md)
- 模块关系架构（Mermaid图解）
- 8大核心模块详解：Main Agent、Subagents、Skills、Commands、Hooks、MCP、Plugins、CLAUDE.md
- 模块协同工作示例
- 顶级开源资源汇总

**适合读者**: Claude Code用户，想要深度定制工作流的开发者

**阅读时间**: 45分钟

**核心要点**:
- ✅ Subagents: 专业化AI助手，独立上下文
- ✅ MCP: 外部系统连接协议，重点介绍测试自动化MCP
- ✅ 快速开始配置（个人版+团队版）

---

### 第二部分：框架与方法论

#### [第3章：BMad 框架：AI驱动的敏捷开发](docs/03-bmad-framework.md)
- BMad架构：4大模块、12+专业代理
- 两阶段工作流：规划 vs 实施
- 三种自适应轨道：Quick Flow、BMad Method、Enterprise
- YAML工作流系统
- 完整使用示例

**适合读者**: 需要结构化AI开发流程的团队，特别是中大型项目

**阅读时间**: 50分钟

**核心要点**:
- ✅ Story文件系统：零上下文丢失
- ✅ 多专业代理协同：Analyst → PM → Architect → Developer → QA
- ✅ 适合：绿地项目、需要完整文档的项目

---

#### [第4章：GitHub Spec Kit：规格驱动开发](docs/04-spec-kit.md)
- Spec Kit核心理念："意图是真理的源泉"
- 四阶段流程：Specify → Plan → Tasks → Implement
- Constitution系统：项目治理原则
- 与BMad详细对比
- 自定义Spec Kit

**适合读者**: 需求明确的小到中型团队，追求简单性的开发者

**阅读时间**: 40分钟

**核心要点**:
- ✅ 工具无关：支持11+ AI工具
- ✅ 质量门控：每阶段验证后才能继续
- ✅ 适合：需求明确的新项目、小团队

---

### 第三部分：实战与定制

#### [第5章：团队定制化流程：从脚手架到部署](docs/05-team-customization.md)
- 参考解决方案对比
- **重点：Project Scaffolding自动化** ⭐
  - 完整Skill实现（前后端架构选择、依赖管理、Git初始化、测试搭建、CI/CD配置）
  - Command实现（交互式问答、自动执行）
  - 使用指南和实际案例
- 不同规模团队的流程建议
- 流程自动化实践

**适合读者**: 技术主管、架构师、DevOps工程师

**阅读时间**: 35分钟

**核心要点**:
- ✅ 完整的project-scaffolding Skill和Command代码
- ✅ 适配不同技术栈（Next.js、Express、FastAPI等）
- ✅ 可直接复用的配置模板

---

#### [第6章：OpenAI Codex 深度对比](docs/06-codex.md)
- Codex vs Claude Code详细对比表
- 性能基准测试结果
- 环境配置方法
- 适用场景分析

**适合读者**: 考虑使用Codex或对比多工具的开发者

**阅读时间**: 20分钟

---

#### [第7章：Google Gemini CLI 工具分析](docs/07-gemini-cli.md)
- 核心特性：1M+ tokens上下文、免费层
- 性能对比：Gemini vs Claude vs Cursor
- 独特功能：ReAct循环、Google Search集成
- 使用建议

**适合读者**: 预算有限的团队，探索多种AI工具的开发者

**阅读时间**: 15分钟

---

### 第四部分：高级实践

#### [第8章：多工具协同：构建高效AI开发工具链](docs/08-multi-tool-collaboration.md)
- 同时使用Claude Code + Codex的策略
- 工具链推荐（按项目规模）
- CLAUDE.md配置最佳实践
- 团队协作配置

**适合读者**: 团队技术决策者，追求最优工具组合的开发者

**阅读时间**: 25分钟

---

#### [第9章：云端自动化：全天候AI编程实践](docs/09-cloud-automation.md)
- Codex云端委托模式
- Claude Code云端化方案
- GitHub Actions集成
- 最佳实践案例

**适合读者**: DevOps工程师，需要CI/CD集成的团队

**阅读时间**: 20分钟

---

### 第五部分：资源大全

#### [第10章：Claude Code 资源大全](docs/10-resources.md)
- Skills资源（官方+社区）
- Subagents集合（davepoon、wshobson等）
- Commands市场
- Plugins市场
- MCP Servers目录（按类别）
- 学习资源和社区

**适合读者**: 所有Claude Code用户

**用途**: 速查手册，快速找到需要的扩展资源

---

#### [第11章：快速参考与最佳实践](docs/11-quick-reference.md)
- 常用命令速查
- 配置模板（MCP、CLAUDE.md、Hooks）
- 故障排查
- 性能优化技巧

**适合读者**: 所有读者

**用途**: 桌面速查手册

---

## 🚀 快速开始

### 初学者路径

```
1. 阅读第1章，了解AI编程工具格局 [25min]
   ↓
2. 阅读第2章前半部分，了解Claude Code基础 [20min]
   ↓
3. 参考第10章，安装基础工具 [15min]
   ↓
4. 使用第11章作为日常参考
```

### 团队决策者路径

```
1. 阅读第1章，理解工具演进 [25min]
   ↓
2. 阅读第3章和第4章，对比BMad和Spec Kit [90min]
   ↓
3. 阅读第8章，了解多工具协同 [25min]
   ↓
4. 阅读第5章，定制团队流程 [35min]
```

### 技术深度路径

```
完整阅读第1-11章 [约5小时]
```

---

## 🛠️ 推荐配置

### 最小配置（个人开发者）

```bash
# 1. 安装Claude Code
npm install -g claude-code

# 2. 安装基础subagents
git clone https://github.com/davepoon/claude-code-subagents-collection.git
cp claude-code-subagents-collection/subagents/*.md ~/.claude/agents/

# 3. 配置MCP（测试+文档）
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

# 4. 创建项目CLAUDE.md
# 参考第2章的模板
```

### 完整配置（团队）

参考[第2章：快速开始套装](docs/02-claude-code-modules.md#243-快速开始套装)

---

## 📊 文档统计

- **总章节数**: 11章
- **总字数**: 约15万字
- **代码示例**: 100+ 个
- **配置模板**: 30+ 个
- **开源资源**: 50+ 个
- **阅读时间**: 约5小时（完整）

---

## 🎯 核心价值

通过本指南，你将学会：

1. ✅ **选择合适的AI编程工具**
   - 理解CLI vs IDE的本质区别
   - 根据团队规模和项目类型选择工具

2. ✅ **深度定制Claude Code**
   - 掌握8大模块的使用
   - 配置MCP servers，特别是测试自动化
   - 创建自定义Subagents、Skills和Commands

3. ✅ **应用成熟的开发框架**
   - BMad：适合需要完整文档和多角色协同的项目
   - Spec Kit：适合需求明确的中小型项目
   - 理解两者的适用场景和组合使用

4. ✅ **构建团队级AI开发流程**
   - Project scaffolding自动化
   - CI/CD集成
   - 多工具协同策略

5. ✅ **访问丰富的开源资源**
   - 50+ 精选的subagents、skills、commands
   - 测试自动化MCP配置
   - 插件市场导航

---

## 🔄 持续更新

本指南会定期更新以跟踪：
- 新工具和新版本（Codex、Gemini CLI等）
- 社区最佳实践
- 新的MCP servers
- 框架更新（BMad、Spec Kit）

**贡献**: 欢迎提交Issue和PR改进文档

---

## 📞 反馈与交流

- **Issues**: 报告错误或建议改进
- **Discussions**: 分享使用经验和最佳实践
- **PRs**: 贡献新的案例或资源

---

## 📄 许可

本指南采用 MIT License 开源。

---

## 🙏 致谢

感谢以下开源项目和社区：

- Anthropic Claude Code团队
- BMad社区 (bmad-code-org)
- GitHub Spec Kit团队
- davepoon/claude-code-subagents-collection
- wshobson/agents
- 所有贡献MCP servers的开发者

---

**开始阅读** → [第1章：CLI工具 vs IDE插件](docs/01-cli-vs-ide.md)
