# 新成员上手指南

## 1. 装 CLI

```bash
npm i -g teamai-cli
teamai --version
```

Node 需要 20 以上。

## 2. 接入团队仓库

```bash
cd 你的项目目录
teamai init https://gitee.com/zck200342/teamai.git --role dev
```

- 角色选 `dev` 或 `qa`，不确定就选 `dev`。
- 作用域默认 `workspace`：只影响当前项目目录，不影响整台机器的其它项目。

## 3. 确认接好了

```bash
teamai doctor     # 环境与配置自检，有红色项照着提示改
teamai list       # 看看拿到了哪些技能、规则、子代理、环境变量
```

## 4. 日常

- 拉代码之后 teamai 会自动同步，不需要手动做什么。
- 想主动更新：`teamai pull`。
- 在 AI 工具里开新会话时也会自动同步一次。

## 5. 出问题怎么办

```bash
teamai doctor --verbose
teamai status     # 当前接入状态：仓库、角色、项目、上次同步时间
```

- 想知道某条规则/技能从哪来：`teamai skill path <名字>`。
- 下发文件被本地改过导致不更新：改回去，或找管理员确认。

## 6. 想贡献

- 改团队技能、规则：在团队仓库提 PR，合并后所有成员下次 pull 生效。
- 有值得沉淀的经验：AI 工具里问团队知识时，teamai 会提示是否分享到 `teamai-learnings`。
