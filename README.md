# teamai 团队 AI 资源仓库

这个仓库是团队的 **AI 资源事实源（远端默认分支）**：成员用 Claude Code、Codex、Cursor、Trae、通义灵码等工具时，
读到的团队技能、编码规则、子代理、环境变量，全部由这里决定。

没有人需要手动复制文件。成员在自己电脑上装一次 teamai CLI、执行一次 `teamai init` 指向本仓库，
之后每次拉代码，teamai 会自动把这里的内容翻译成各个工具自己的原生格式
（`.claude/skills/`、`.cursor/rules/`、`AGENTS.md` 里的托管块……）并写入对应位置。

```
       远程仓库（本仓库默认分支）
   https://gitee.com/zck200342/teamai.git
                │  teamai pull
                ▼
        成员电脑上的 teamai 缓存
                │  按各工具自己的格式渲染
   ┌────────────┼───────────┬──────────┐
Claude Code    Codex      Cursor    其它工具
```

## 三个分支，各管一件事

| 分支 | 内容 | 由谁写 |
| --- | --- | --- |
| `master`（远端默认分支，就是这里） | 技能、规则、子代理、环境变量声明、团队文档 | 人编辑，或 `teamai push` |
| `teamai-reports` | 成员名册、会话统计 | teamai 自动提交，不要手改 |
| `teamai-learnings` | 团队沉淀的经验 | 人 review 后合并 |

后两个是孤儿分支（与默认分支没有共同历史），第一次有人接入时才会自动出现，暂时看不到是正常的。

## 目录结构

```
teamai.yaml              团队身份：仓库地址、平台、语言、下发策略（别删）
manifest/
  roles.yaml             角色 → 命名空间（谁能拿到哪批资源）
  projects.yaml          项目 → 命名空间（可选）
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

三条摆放规则（都按 teamai 0.30 实测过）：

1. **根级文件所有角色都收**：`rules/code-style.md`、`claudemd/team.md`。
2. **多一层目录名 = 命名空间**：`rules/backend/api-errors/RULE.md` 只在角色声明了 `backend` 时下发。
   同名时，命名空间里的文件**整体替换**根级同名文件，不是逐行合并。
3. **技能必须放进命名空间**：设了 `manifest/roles.yaml` 之后，只有 `skills/<命名空间>/<技能名>/` 会下发，
   而且要那个角色点名了该命名空间。所以团队通用技能放在 `skills/common/`，两个角色都写着 `skills: [common]`。
   根级 `skills/<技能名>/` 只对没设角色的成员生效。

## 成员怎么接入（3 步）

```bash
# 1. 装 CLI（Node 20+），已装过可跳过
npm i -g teamai-cli

# 2. 在自己的业务项目目录里接入（角色选 dev 或 qa）
cd 你的项目目录
teamai init https://gitee.com/zck200342/teamai.git --role dev

# 3. 确认拿到了东西
teamai doctor
teamai list
```

注意：Gitee 不在 teamai 内置的平台列表里，所以 `teamai.yaml` 里写的是 `provider: git`（通用 Git）。
clone / pull / push 都走系统 git 和凭据助手，但**自动开 PR、网页侧成员接口不可用**——
推送后要人在 Gitee 网页上手动开合并请求。

### 从 GitHub 接入

如果团队使用 GitHub 上的仓库，在业务项目目录中用以下命令完成第 2 步：

```bash
teamai init https://github.com/2842530297/teamai --scope workspace
```

按提示选择角色和 AI 工具。看到 `teamai initialized successfully!` 后，团队资源会在下次启动 AI 会话时同步。也可以在项目目录中运行以下命令，立即同步并查看工作区状态：

```bash
teamai pull
teamai status
```

同步完成后，可在项目目录中查看对应工具的资源，例如 Claude Code 的技能位于 `.claude/skills/`。

## 改完之后团队怎么拿到

```bash
# 推一个技能到分支，再去 Gitee 网页开合并请求
teamai push --branch feat/new-skill

# 只推某个技能 / 推全部
teamai push --skill my-skill
teamai push --all
```

合并进默认分支之后，其他成员下次 `teamai pull` 就会更新。
`hooks/`、`mcp/`、`docs/` 这三类不走 `push`，直接 `git commit` + `git push` 即可。

## 常见疑问

- **成员本地为什么看不到这些文件？** 它们被渲染成各工具的原生格式，并且写进了 clone 的 `.git/info/exclude`，
  不会出现在业务仓库的 `git status` 里。
- **改了技能，成员多久生效？** 下次 `teamai pull`——通常在他们拉代码、或在 AI 工具里开新会话时自动触发。
- **只想给部分人发某个技能？** 用 `manifest/roles.yaml` 的命名空间，不要为这个新建仓库。
- **敏感信息放哪？** 永远不放进仓库。`env/secrets.yaml` 只声明 key 和获取地址。
- **仓库现在是公开的**：里面不要放内部业务代码、真实密钥、客户数据。要私有就在 Gitee 仓库设置里改成私有，
   并把成员加成开发者。
