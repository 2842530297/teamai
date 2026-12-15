# TeamAI 成员常用命令

在业务项目目录打开 Codex 或 Claude Code，加载 [TeamAI 技能](https://github.com/Tencent/teamai-cli/tree/main/skills/teamai) 后，发给 Agent：

```text
/teamai 请在当前项目接入 https://github.com/2842530297/teamai.git，使用 dev 角色，接入后同步团队资源。
```

测试成员把 `dev` 换成 `qa`。

| 命令 | 用途 |
| --- | --- |
| `teamai pull` | 同步最新的团队技能、规则和配置。 |
| `teamai status` | 查看当前接入的团队、角色和同步状态。 |
| `teamai list` | 查看当前项目可用的团队资源。 |
| `teamai doctor` | 检查接入或同步出了什么问题。 |
| `teamai packages` | 收到团队包变更提示后，安装团队声明的工具包。 |
