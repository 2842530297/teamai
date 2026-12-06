# TeamAI CLI 使用指南

> 本文整理自对腾讯开源项目 [Tencent/teamai-cli](https://github.com/Tencent/teamai-cli) 的研究，包括 README、产品设计、快速入门指南和团队成员使用文档。内容以中文编写，保留完整安装步骤、常用命令、实战案例、风险提示和官方参考资料。

## 一、TeamAI 到底是干什么的？

TeamAI 不是一个全新的 AI Coding Agent，而是一个建立在现有 AI Coding Agent 之上的**团队 AI 能力管理、分发和知识沉淀平台**。

假设你的团队有 20 个开发人员：

- 有人使用 Claude Code。
- 有人使用 Codex。
- 有人使用 Cursor。
- 有人使用 CodeBuddy。
- 有人使用 dsh。
- 每个人都有自己的 Skills、Rules、MCP 和开发经验。

传统情况下，这些人的 AI 能力是相互独立的。一个人调教出来的 AI，其他人很难直接复用。

TeamAI 就是来解决这个问题的。

**TeamAI 的核心架构：统一管理资源，各个 AI Agent 独立执行任务。**

TeamAI 不负责替代你的大模型，也不负责替代 Claude Code、Codex、Cursor、CodeBuddy、dsh 等 AI Coding Agent，而是让这些工具能够使用同一套团队 AI 资产。

```mermaid
flowchart TB
    subgraph Members["团队成员"]
        A1["开发者 A（Claude Code）"]
        A2["开发者 B（Codex）"]
        A3["开发者 C（Cursor）"]
        A4["开发者 D（CodeBuddy）"]
        A5["开发者 E（dsh）"]
    end

    subgraph TeamAI["TeamAI 统一管理层"]
        R1["Skills / Rules / Agents"]
        R2["MCP / Hooks / Models / Workflows"]
        R3["Docs / Learnings / TeamWiki / Dashboard"]
    end

    subgraph GitRepo["Git 团队资产仓库"]
        G1["my-team-ai 私有仓库"]
    end

    A1 -->|复用团队 AI 资产| TeamAI
    A2 -->|复用团队 AI 资产| TeamAI
    A3 -->|复用团队 AI 资产| TeamAI
    A4 -->|复用团队 AI 资产| TeamAI
    A5 -->|复用团队 AI 资产| TeamAI
    TeamAI -->|推送 / 拉取| G1
    G1 -->|同步配置与经验| TeamAI
```

## 二、它主要提供什么能力？

| 功能 | 实际作用 |
|--------|--------|
| Skills | 共享已经编写好的 AI 技能 |
| Rules | 统一团队的开发规范 |
| Agents | 共享专用 Agent 配置 |
| MCP | 统一配置外部工具 |
| Hooks | 在特定会话节点执行操作 |
| Models | 分发模型相关配置 |
| Workflows | 统一任务执行流程 |
| Docs | 共享团队文档 |
| Learnings | 沉淀团队解决问题的经验 |
| TeamWiki | 代码库知识图谱 |
| Dashboard | 查看团队 AI 使用情况 |
| Scorers | AI 执行效果评估 |

官方将这些能力划分为三个层次：

```mermaid
flowchart TB
    subgraph L3["L3：Team Improvement —— 团队持续改进"]
        I1["使用统计"]
        I2["会话分析"]
        I3["效果评估"]
        I4["经验反馈"]
    end

    subgraph L2["L2：Team Context —— 团队上下文"]
        C1["Learnings 历史经验"]
        C2["Docs 团队文档"]
        C3["TeamWiki 代码知识图谱"]
    end

    subgraph L1["L1：Team Execution —— 团队执行能力"]
        E1["Skills"]
        E2["Rules"]
        E3["Agents"]
        E4["MCP"]
        E5["Hooks"]
        E6["Workflows"]
    end

    L1 --> L2 --> L3
```

其中团队上下文（L2）和持续改进（L3）功能目前仍属于 Beta 阶段。

## 三、作为普通用户，应该如何使用？

有两种接入方式，一种是让 AI 帮你安装，另一种是自己通过 CLI 安装。

### 方式一：让任意 AI Coding Agent 帮你安装（推荐）

打开你正在使用的 AI Coding Agent（Claude Code、Codex、Cursor、CodeBuddy、dsh 等均可），发送下面这段话：

> TeamAI 不限定某一种 AI 工具，具体集成方式取决于对应工具是否支持 Skill、Rules、MCP 或 Hooks 等能力，建议以 TeamAI 官方文档和工具自身说明为准。

```text
帮我安装 TeamAI Skill：
https://github.com/Tencent/teamai-cli/tree/main/skills/teamai

加载 TeamAI Skill，然后从零为我搭建 TeamAI 环境。
使用独立的 Git 仓库管理我的 AI 资产，执行修改前先告诉我需要修改哪些配置。
```

安装完成后，就可以通过自然语言管理 TeamAI。

例如：

```text
/teamai 查看我目前有哪些 Skills
```

```text
/teamai 把我的代码分析 Skill 分享给团队
```

```text
/teamai 打开 TeamAI Dashboard
```

这是官方推荐的交互方式之一。

### 方式二：手动安装 CLI

**Step 1：检查环境**

建议准备 Node.js 20+、npm、Git，以及已经能够正常工作的 AI Coding Agent。

```bash
node -v
npm -v
git --version
```

**Step 2：安装 TeamAI**

```bash
npm install -g teamai-cli
```

检查安装情况：

```bash
teamai --version
teamai --help
```

> 你不需要 clone 腾讯的 TeamAI CLI 源码仓库，也不需要自己编译。

**Step 3：准备团队资产仓库（管理员）**

这一步只针对团队管理员或仓库维护者。普通成员可以跳过，直接使用公司/团队已经建好的 TeamAI 仓库地址进入 Step 4。

管理员需要在 GitHub 或者公司内部 Git 平台创建一个私有仓库，例如：

```text
my-team-ai
```

这里需要区分三个仓库：

| 仓库 | 用途 |
|--------|--------|
| Tencent/teamai-cli | TeamAI 工具的源码 |
| company/team-ai（示例） | 存放团队共享的 Skills、Rules、配置和知识 |
| 你的业务代码仓库 | 实际开发的代码 |

它们不一定是同一个仓库。普通成员通常只接触团队资产仓库和业务代码仓库，不需要自己创建 TeamAI 仓库。

如果不想从零创建，管理员也可以从官方的 [teamai-hub 模板仓库](https://github.com/teamai-hub) 开始。

管理员与普通成员的职责可以简单理解为：

```text
管理员：创建团队资产仓库 → 配置权限 → 评审并合并资源 PR
普通成员：获取团队仓库地址 → teamai init → 拉取并使用团队资源
```

**Step 4：初始化 TeamAI（成员接入）**

普通成员拿到公司/团队提供的 TeamAI 仓库地址后，直接执行初始化即可，不需要自己创建仓库。

如果你只希望当前项目使用 TeamAI：

```bash
cd your-project

teamai init https://github.com/your-company/team-ai
```

如果希望整个电脑上的项目都可以使用：

```bash
teamai init https://github.com/your-company/team-ai --scope user
```

两者的区别：

| Scope | 作用范围 | 适用场景 |
|--------|--------|--------|
| Workspace Scope | 只对指定项目生效 | 适合首次测试 |
| User Scope | 用户级资源，多个项目均可使用 | 日常稳定使用 |

> 注意：`--scope user` 中的 `user` 是固定参数值，表示“用户级作用域”，不是你的电脑用户名或账号名，不需要替换；命令中的仓库地址 `https://github.com/your-company/team-ai` 才需要换成你实际使用的团队仓库地址。

**指定要接入的 AI Agent（可选）**

默认不指定 `--agent` 时，`teamai init` 会检测本机已经安装的 AI Coding Agent，并弹出选择列表，建议把检测到的工具都选上。

也可以显式指定要接入的工具，例如只给 Codex 接入：

```bash
teamai init https://github.com/your-company/team-ai --agent codex
```

一次接入多个工具时，可以重复传参，也可以用逗号分隔（`claude`、`codex`、`cursor`、`codebuddy`、`workbuddy`、`dsh` 等都是支持的取值）：

```bash
teamai init https://github.com/your-company/team-ai --agent codex,claude,dsh
```

初始化完成后，TeamAI 会识别 Git 平台、处理认证、检测 AI 工具并安装对应的会话钩子；指定过的 Agent 在下次打开会话时会自动从团队仓库拉取 Skills、Rules、MCP 等资源，无需手动同步。想立即刷新时，也可以手动执行 `teamai pull`。

**Step 5：检查环境**

```bash
teamai doctor
teamai status
teamai list
```

如果没有异常，打开你初始化时指定的 AI Coding Agent（例如 Codex）聊天即可；会话启动时 TeamAI 会自动拉取团队仓库里的资源。

### 普通成员如何提交自己的修改？

普通成员通常不直接往 `master` 推文件，而是走「分支 + 合并请求」，让管理员（通常是创建仓库的人）审核后合并。

**文档类（`docs/`）**

文档直接改团队仓库里的 `docs/` 目录，然后推分支并在 Gitee 网页手动发起合并请求：

```bash
git clone https://gitee.com/zck200342/teamai.git
cd teamai
git checkout -b docs/update-guide

# 修改或新增 docs/ 下的文档，例如：
# docs/TeamAI-CLI-使用指南.md

git add docs/TeamAI-CLI-使用指南.md
git commit -m "docs: update guide"
git push origin docs/update-guide
```

推完去 Gitee 仓库页发起 Merge Request，管理员合并后，其他成员下次 `teamai pull` 就会同步。如果普通成员没有仓库写权限，先在 Gitee 上 Fork 这个仓库，推到自己的 Fork，再从 Fork 向主仓库发起合并请求。

**Skills / Rules 等 AI 资源**

用 `teamai push`（或 `/teamai` 自然语言指令），TeamAI 会根据你接入时选择的角色，自动放到对应的命名空间目录：

| 资源类型 | 仓库里的位置 |
|--------|--------|
| 文档 | `docs/` |
| 通用技能（dev / qa 角色都有） | `skills/common/<技能名>/SKILL.md` |
| 后端规范（dev 角色） | `rules/backend/<规则名>.md` |

因为 Gitee 走的是通用 Git 接入（`provider: git`），TeamAI 不会自动创建 PR/MR；`teamai push` 推完分支后，需要到 Gitee 网页手动开合并请求。成员名册在 `teamai-reports` 分支由 TeamAI 自动维护，普通成员不需要手动上传。

## 四、实际使用案例：共享一个模型分析 Skill

假设你经常需要 AI 分析不同的大模型源码，包括：

- 模型整体架构。
- Attention 和 GDN 的执行路径。
- Tensor Shape 变化。
- KV Cache 管理机制。
- NPU 算子调用。
- Prefill 和 Decode 的性能瓶颈。

每次都重新告诉 AI 应该怎么分析，显然效率很低。

```mermaid
flowchart LR
    A["AI 创建 llm-model-analysis Skill"] --> B["teamai push 上传到团队仓库"]
    B --> C["提交到分支并发起 PR，等待评审合并"]
    C --> D["其他成员 teamai pull 同步"]
    D --> E["重新启动会话，复用团队 Skill"]
```

### 第一步：让 AI 创建一个 Skill

在你的 AI Coding Agent 中输入（下面以 Claude Code 为例）：

```text
帮我创建一个名为 llm-model-analysis 的 Skill，专门用于分析大模型推理框架源码。

要求分析模型架构、Tensor Shape、Attention、GDN、KV Cache、Prefill、Decode、NPU 算子调用和性能瓶颈。

输出完整的函数调用链、源码位置、数据流和结构图。所有结论必须有源码依据，禁止猜测。
```

假设最终生成的目录如下：

```text
~/.claude/skills/
└── llm-model-analysis/
    └── SKILL.md
```

### 第二步：把 Skill 上传到 TeamAI

```bash
teamai push --skill ~/.claude/skills/llm-model-analysis
```

或者直接输入：

```text
/teamai 把 llm-model-analysis Skill 分享给团队
```

TeamAI 会将资源提交到分支并发起 PR，等待评审合并。

### 第三步：其他成员同步 Skill

其他同事初始化 TeamAI 后：

```bash
teamai pull
```

或者在支持自动同步的 AI 工具中重新启动会话，即可获得团队共享的 Skill。

这就是 TeamAI 最基本，也是最有实际价值的使用场景。

## 五、比较值得关注的功能：团队经验沉淀

TeamAI 不仅可以共享 Skill，还可以共享解决问题的经验。

例如，你今天解决了一个问题：

```text
Ascend NPU 推理过程中，
某个 Attention 算子出现 Shape 不匹配。
```

传统情况下，这个问题的分析过程可能只保存在你自己的 AI 聊天记录中。下一次其他同事遇到相同的问题，又要重新分析一遍。

TeamAI 提供了 Recall 机制。

启用：

```bash
teamai recall enable
```

搜索历史经验：

```bash
teamai recall "Attention shape mismatch"
```

```bash
teamai recall "Ascend NPU KV Cache"
```

```mermaid
flowchart LR
    A["Recall 默认关闭"] --> B["teamai recall enable 启用"]
    B --> C["Agent 检索团队积累的经验"]
    C --> D["符合条件的会话结束时提示成员分享经验"]
    D --> E["经验沉淀回 Learnings，持续积累"]
```

其设计思路如下：Recall 默认关闭，启用后可让 Agent 检索团队积累的经验，并在符合条件的会话结束时提示成员分享经验。它并不是自动训练模型，也不是修改模型权重。

## 六、TeamAI 仓库里面究竟存储什么？

从官方的资源设计来看，你自己的团队仓库可以组织成类似下面这样：

```text
my-team-ai/
├── teamai.yaml
│
├── skills/
│   ├── llm-model-analysis/
│   │   └── SKILL.md
│   ├── npu-performance/
│   │   └── SKILL.md
│   └── code-review/
│       └── SKILL.md
│
├── rules/
│   ├── coding-style.md
│   └── python-rules.md
│
├── agents/
│   └── reviewer.yaml
│
├── hooks/
│   └── hooks.yaml
│
├── mcp/
│   └── mcp.yaml
│
├── models/
│   └── models.yaml
│
├── workflows/
├── docs/
├── learnings/
└── teamwiki/
```

> 以上是根据官方目录规范构造的示例，并非初始化后必然生成的全部文件。

可以将它理解为一个 **AI 能力资产仓库**，通过 Git 实现版本管理、协作和分发。

## 七、日常使用命令速查

| 命令 | 用途 |
|--------|--------|
| `teamai init` | 初始化团队环境 |
| `teamai init <repo> --agent <name>` | 只给指定 Agent 接入（可重复或逗号分隔） |
| `teamai init <repo> --scope user` | 用户级初始化，本机所有项目可用 |
| `teamai doctor` | 检查配置问题 |
| `teamai status` | 查看资源状态 |
| `teamai list` | 查看团队资源 |
| `teamai pull` | 同步团队资源 |
| `teamai pull --dry-run` | 预览同步操作 |
| `teamai push` | 分享本地资源 |
| `teamai roles list` | 查看角色 |
| `teamai tags list` | 查看标签 |
| `teamai recall enable` | 启用经验检索 |
| `teamai recall "关键词"` | 检索历史经验 |
| `teamai dashboard` | 打开本地仪表盘 |
| `teamai session save` | 保存脱敏会话摘要 |
| `teamai session migrate` | 迁移 AI 工具会话 |
| `teamai digest` | 生成团队周度摘要 |

## 八、TeamAI 和其他 AI 工具有什么区别？

| 能力 | AI Coding Agent（如 Claude Code、Codex、Cursor、dsh） | TeamAI |
|--------|--------|--------|
| 与大模型交互 | 支持 | 不是核心职责 |
| 编写代码 | 支持 | 依赖 Agent |
| 分析源码 | 支持 | 依赖 Agent |
| 执行终端命令 | 支持 | 主要执行管理命令 |
| 单独管理 Skills | 支持 | 支持 |
| 跨 Agent 共享 Skills | 需要自行处理 | 核心能力 |
| 团队统一开发规范 | 需要自行配置 | 支持 |
| 团队经验沉淀 | 需要额外实现 | 支持 |
| Git PR 审核机制 | 非核心能力 | 资源分发机制 |
| 团队 AI 使用分析 | 因工具而异 | 支持 |

它们不是竞争关系，而是互补关系。

## 九、个人用户有没有必要使用？

我认为有价值，尤其是你同时使用多个 AI Coding Agent 的情况下。

> 以上是基于使用场景的主观适用性评价，并非官方测试数据。

## 十、如果是你，我建议如何落地？

你可以先建立自己的 AI 工程能力仓库，例如 `ai-engineering-skills`，逐渐沉淀下面这些能力。

| Skill 名称（建议自建） | 用途 |
|--------|--------|
| llm-model-analysis | 大模型架构分析 |
| ascend-npu-analysis | 昇腾 NPU 源码分析 |
| vllm-analysis | vLLM 推理框架分析 |
| tensor-shape-trace | Tensor Shape 追踪 |
| kv-cache-analysis | KV Cache 机制分析 |
| performance-analysis | 性能瓶颈定位 |
| repository-research | GitHub 仓库调研 |
| architecture-diagram | 架构图和数据流分析 |
| paper-analysis | 技术论文解读 |

建议按照以下顺序接入：

```mermaid
flowchart LR
    A["1. 安装 TeamAI CLI；管理员准备仓库，成员获取地址"] --> B["2. 先选择一个测试项目初始化"]
    B --> C["3. 创建并上传第一个模型分析 Skill"]
    C --> D["4. 验证不同 AI Coding Agent 能否复用同一个 Skill"]
    D --> E["5. 逐渐引入 Rules、MCP 和 Workflows"]
    E --> F["6. 最后再尝试 Recall 和 Dashboard"]
```

1. 安装 TeamAI CLI；管理员准备团队资产仓库，普通成员获取团队仓库地址。
2. 先选择一个测试项目初始化。
3. 创建并上传第一个模型分析 Skill。
4. 验证不同 AI Coding Agent（如 Claude Code、Codex、Cursor、dsh）能否复用同一个 Skill。
5. 逐渐引入 Rules、MCP 和 Workflows。
6. 最后再尝试 Recall 和 Dashboard。

## 十一、安全注意事项与风险

TeamAI 可以分发 Hooks、MCP 和环境配置，这些资源可能涉及本地命令执行和数据访问。使用前需要注意：

- **先在测试项目中使用**，不要一上来就全局安装不熟悉的团队配置。
- **不要将 API Key、公司内部敏感信息直接提交到 Git**，团队仓库应保持最小权限访问。
- **审核团队资源再合并**，Hooks 和 MCP 配置应经过评审，避免执行未经验证的本地命令。
- **注意 Scope 影响范围**，User Scope 会作用于本机多个项目，正式启用前先验证配置。
- **集成效果因环境而异**，本次研究基于官方仓库及使用文档，尚未实际安装运行，不能保证每个 Agent 在你本地的集成效果完全一致。

## 十二、官方参考资料

| 文档 | 地址 |
|--------|--------|
| 中文 README | [查看文档](https://github.com/Tencent/teamai-cli/blob/main/README.zh-CN.md) |
| 中文使用指南 | [查看文档](https://github.com/Tencent/teamai-cli/blob/main/docs/usage-guide.zh-CN.md) |
| 快速入门 | [查看文档](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/zh-CN/getting-started.md) |
| 成员使用指南 | [查看文档](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/zh-CN/member-guide.md) |
| 官方 Skill | [查看源码](https://github.com/Tencent/teamai-cli/tree/main/skills/teamai) |

## 总结

**TeamAI 最核心的价值，是将原来属于某个开发者、某个 AI 工具的能力，变成可复用、可管理、可持续积累的 AI 工程资产。**

对于经常需要研究不同推理框架和大模型源码的用户，我认为值得尝试。即使只有一个人使用，也可以将它作为个人 AI 能力管理平台。
