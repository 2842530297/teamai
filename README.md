# my-team 团队 AI 资源仓库

这个仓库是团队的 **AI 资源事实源（main 分支）**：成员用 Claude Code、Codex、Cursor、Trae、通义灵码等工具时，
读到的团队技能、编码规则、子代理、环境变量，全部由这里决定。

没有人需要手动复制文件。成员在自己电脑上装一次 teamai CLI、执行一次 `teamai init` 指向本仓库，
之后每次拉代码，teamai 会自动把这里的内容翻译成各个工具自己的原生格式
（`.claude/skills/`、`.cursor/rules/`、`AGENTS.md` 里的托管块……）并写入对应位置。

```
   GitHub 仓库（本仓库 main 分支）
             │  teamai pull
             ▼
     成员电脑上的 teamai 缓存
             │  按各工具自己的格式渲染
   ┌─────────┼──────────┬──────────┐
Claude Code  Codex   Cursor    其它工具
```

## 三个分支，各管一件事

| 分支 | 内容 | 由谁写 |
| --- | --- | --- |
| `main`（就是这里） | 技能、规则、子代理、环境变量声明、团队文档 | 人编辑，或 `teamai push` |
| `teamai-reports` | 成员名册、会话统计 | teamai 自动提交，不要手改 |
| `teamai-learnings` | 团队沉淀的经验 | 人 review 后合并 |

后两个是孤儿分支（与 main 没有共同历史），第一次接入时才会出现，暂时看不到是正常的。

## 目录结构

```
teamai.yaml              团队身份：仓库地址、平台、语言、下发策略（别删）
manifest/
  roles.yaml             角色 → 命名空间（谁能拿到哪批资源）
  projects.yaml          项目 → 命名空间（可选）
skills/                  AI 技能，一个技能一个文件夹，里面是 SKILL.md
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

两条摆放规则：

1. **放在根级 = 所有成员都有**：`rules/code-style.md`、`skills/team-conventions/`。
2. **多一层目录名 = 命名空间**：`rules/backend/api-errors/RULE.md` 只在角色声明了 `backend` 命名空间时才下发。
   同名时，命名空间里的文件**整体替换**根级的同名文件，不是逐行合并。

## 第一次放进 GitHub（网页版，5 步）

1. 打开 https://github.com/new ，Repository name 填 `my-team-teamai`，选 **Private**，
   不要勾 "Add a README file"（本地已经有了），点 Create repository。
2. 把新建仓库页面给出的地址复制下来，例如 `https://github.com/你的账号/my-team-teamai.git`，
   打开本地的 `teamai.yaml`，把 `repo:` 那一行换成它。
3. 在 GitHub 仓库首页点 **"uploading an existing file"**，把本文件夹**里面**的内容全部拖进去，
   提交信息填 `初始化团队 AI 资源仓库`。（拖的是里面的文件和文件夹，不是外层这个文件夹。）
4. 更省事的办法是用命令行（已安装 Git）：

   ```bash
   cd my-team-teamai
   git init
   git add -A
   git commit -m "初始化团队 AI 资源仓库"
   git branch -M main
   git remote add origin https://github.com/你的账号/my-team-teamai.git
   git push -u origin main
   ```

5. 回到自己电脑接入：

   ```bash
   npm i -g teamai-cli
   teamai init https://github.com/你的账号/my-team-teamai.git
   teamai doctor
   ```

## 改完之后团队怎么拿到

```bash
# 改一个技能：推到分支，走 PR；合并进 main 后，其他成员下次 pull 自动更新
teamai push --branch feat/new-skill

# 只推某个技能 / 推全部
teamai push --skill my-skill
teamai push --all
```

推送前建议先在本地校验：`teamai review --branch`。

规则、子代理、环境变量同样用 `push`；`hooks/`、`mcp/`、`docs/` 用普通的 git 提交即可
（`push` 不接管这三类）。

## 常见疑问

- **成员本地为什么看不到这些文件？** 它们被渲染成各工具的原生格式，并且写进了 clone 的 `.git/info/exclude`，
  不会出现在业务仓库的 `git status` 里。
- **改了技能，成员多久生效？** 下次 `teamai pull`——通常在他们拉代码、或在 AI 工具里开新会话时自动触发。
- **只想给部分人发某个技能？** 用 `manifest/roles.yaml` 的命名空间，不要为这个新建仓库。
- **敏感信息放哪？** 永远不放进仓库。`env/secrets.yaml` 只声明 key 和获取地址。
- **想换仓库名/团队名？** 改 `teamai.yaml` 的 `team`、`repo`，再全局替换 README 里的名字即可。
