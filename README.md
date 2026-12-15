# TeamAI 团队 AI 资源仓库

这里保存团队共用的 AI 技能、规则、子代理、文档和工具配置。成员在自己的业务目录打开
Codex、Claude Code 等 AI Agent，接入本仓库后，TeamAI 会按角色把团队资源放到工具能读取的位置。

- 默认分支为 `master`。 [GitHub 仓库](https://github.com/2842530297/teamai)
- 下文以 TeamAI CLI 0.31.0 为例，CLI 需要 Node.js 20 或更高版本。
- 仓库根目录还包含一个 npm 安装示例，可以在新目录里按锁文件安装和验证。

## 三个分支，各管一件事

| 分支 | 内容 | 由谁写 |
| --- | --- | --- |
| `master`（远端默认分支，就是这里） | 技能、规则、子代理、环境变量声明、团队文档 | 人编辑，或 `teamai push` |
| `teamai-reports` | 成员名册、会话统计 | teamai 自动提交，不要手改 |
| `teamai-learnings` | 团队沉淀的经验 | 人 review 后合并 |

后两个是孤儿分支（与默认分支没有共同历史），第一次有人接入时才会自动出现，暂时看不到是正常的。

## 目录结构

```
teamai.yaml              团队身份、平台、语言和下发策略
package.json             npm 安装示例及检查命令
package-lock.json        npm 安装示例的依赖锁文件
manifest/
  roles.yaml             角色 → 命名空间（谁能拿到哪批资源）
skills/                  AI 技能：skills/<命名空间>/<技能名>/SKILL.md
rules/                   编码规则：单文件 .md，或 <名字>/RULE.md 文件夹
agents/                  子代理定义（.yaml，或 <名字>/AGENT.md）
claudemd/                写进 CLAUDE.md / AGENTS.md 的团队手册
env/
  env.yaml               非敏感环境变量
  secrets.yaml           敏感变量的声明（只写 key 与获取地址，永不写值）
docs/                    团队文档（同步到成员本地文档目录）
hooks/                   钩子：会话开始 / 结束时执行脚本
mcp/                     MCP 服务器清单
models/                  模型别名
workflows/               工作流（可覆盖 teamai 自带的同名工作流）
scorers/                 评分器（判断类任务用）
benchmarks/              评测套件
members/                 名册占位（真正的名册在 teamai-reports 分支）
```

仓库当前的资源分发示例

1. **根级文件所有角色都收**：`rules/code-style.md`、`claudemd/team.md`。
2. **多一层目录名 = 命名空间**：`rules/backend/api-errors/RULE.md` 只在角色声明了 `backend` 时下发。
   同名时，命名空间里的文件**整体替换**根级同名文件，不是逐行合并。
3. **按角色发放技能**。当前清单给 `dev` 配的是 `common` 和 `dev`，给 `qa` 配的是 `common` 和 `qa`。例如，测试用例设计技能放在 `skills/qa/design-test-cases/`。详见 [角色清单](manifest/roles.yaml)。

## 用 AI Agent 接入团队仓库

### 1. 在业务目录打开 Agent

已有业务项目时，在项目根目录打开 Codex 或 Claude Code。想试跑本仓库的 npm 示例时，
可以先让 Agent 把 `https://github.com/2842530297/teamai.git` 克隆到一个新目录，再在检出目录打开会话。

### 2. 加载 TeamAI 技能

首次使用时，可以把下面这段话发给 Agent。已经加载过技能的成员可以直接进入下一步。

```text
请从官方目录安装并加载 TeamAI 技能：
https://github.com/Tencent/teamai-cli/tree/main/skills/teamai

请检查 Node.js 和 TeamAI CLI。如果尚未安装 CLI，请运行 npm install -g teamai-cli，并用 teamai --version 确认版本。
```

### 3. 在对话中接入、同步并检查

研发成员可以直接复制下面的提示词。测试成员把角色 `dev` 改成 `qa`。

```text
/teamai 请在当前项目以 workspace 作用域接入团队仓库：
https://github.com/2842530297/teamai.git

使用 dev 角色。接入后请运行 teamai pull、teamai doctor 和 teamai list。
告诉我当前项目接入了哪个仓库、同步到了哪些团队技能，以及需要我处理的诊断项。
```

在 Codex 中，也可以先从技能列表选择 `$teamai`，再输入同一段接入要求。
需要 GitHub 登录时，按 Agent 的提示完成登录。

如果需要手动复现，这是只配置 Codex 的终端示例。

```powershell
teamai init https://github.com/2842530297/teamai.git --scope workspace --role dev --agent codex
teamai pull
teamai doctor
teamai list
```

### 日常用法

| 你想做什么 | 操作 |
| --- | --- |
| 获取最新团队资源 | 在业务目录运行 `teamai pull`。支持启动钩子的工具也能在新会话中同步。 |
| 确认当前接入的仓库和角色 | 运行 `teamai status`，再用 `teamai list` 查看团队资源。 |
| 使用测试技能 | `qa` 成员可以对 Agent 说「请使用 `design-test-cases` 为订单取消设计测试用例」。 |
| 试跑团队工作流 | 同步后让 Agent 运行 `demo`，按提示确认。也可以用 `teamai workflow start demo --driver local` 在终端运行。 |

## 在新目录验证 npm 安装

请 Agent 从准备放测试目录的父目录运行以下命令，也可以自己在 PowerShell 执行。已经克隆时，进入检出目录，从 `npm ci` 开始。

```powershell
git clone https://github.com/2842530297/teamai.git teamai-npm-test
cd teamai-npm-test
npm ci
npm test
npm run lint
node -e "const isNumber = require('is-number'); console.log(isNumber('42'), isNumber('abc'))"
```

末行应输出 `true false`。`npm ci` 按本仓库的 `package-lock.json` 安装 `is-number@7.0.0`。
将包声明加到团队的 `teamai.yaml` 后，成员通过 `teamai pull` 同步包清单，再用 `teamai packages` 安装团队工具包。
[TeamAI 工具包指南](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/sharing.md#packages)

## 改完之后团队怎么拿到

```bash
# 把本地资源提交到变更分支，供团队评审
teamai push --branch feat/new-skill

# 只推某个技能 / 推全部
teamai push --skill my-skill
teamai push --all
```

合并进默认分支之后，其他成员下次 `teamai pull` 就会更新。使用通用 Git 模式时，可以在 GitHub 网页发起合并请求。
管理员也可以直接在团队仓库维护 `hooks/`、`mcp/` 和 `docs/` 中的文件，并通过 Git 提交流程发布。

## 常见疑问

- **成员本地为什么看不到这些文件？** 它们被渲染成各工具的原生格式，并且写进了 clone 的 `.git/info/exclude`，
  不会出现在业务仓库的 `git status` 里。
- **改了技能，成员多久生效？** 成员运行 `teamai pull` 后就能收到更新。支持启动钩子的工具也会在新会话中同步。
- **只想给部分人发某个技能？** 用 `manifest/roles.yaml` 的命名空间，不要为这个新建仓库。
- **敏感信息放哪？** 永远不放进仓库。`env/secrets.yaml` 只声明 key 和获取地址。
- **仓库可见性**。内部资源可放在有访问控制的团队仓库。

## 官方文档

- [TeamAI CLI 使用指南](https://github.com/Tencent/teamai-cli/blob/main/docs/usage-guide.md)
- [在 AI Agent 内使用 TeamAI 技能](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/skill.md)
- [成员日常使用](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/member-guide.md)
