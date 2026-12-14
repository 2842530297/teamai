# Skill 基准测试最小模板

`with-skill` 使用已同步的团队资源，`without-skill` 仅排除指定的 Skill。两组共用工具、角色、起始提交、任务和验收标准。默认每组跑一次，同一套验收标准只评估交付结果。

## 替换模板

1. 在 `SUITE.yaml` 把 `repo` 换成可克隆的业务仓库 URL，把 `arms[1].team.without` 换成目标 Skill 在 TeamAI 资源仓库中的路径，例如 `skills/dev/noop-test`。按需调整 `defaults.tool` 和 `defaults.role`，确保该工具和角色能收到目标 Skill。保证待测 Skill 仅由 TeamAI 下发，避免业务仓库或工具的用户级配置向两组提供另一份副本。
2. 在 `tasks/task-001.yaml` 填写业务仓库中可获取的 40 位 `startingCommit`，替换示例 `title`、`prompt` 和 `successCriteria` 内的任务专项标准。把专项标准写成能从回复或文件中直接核对的条件。两组使用同一份提示和标准。

## 校验与运行

填完后提交并推送配置分支。在已接入该 GitHub 团队仓库的业务项目检出目录中执行以下命令，把 `your-benchmark-branch` 换成实际分支名。`--team-ref` 将当前工作区固定到该分支，执行 `teamai pull --team-ref master` 可恢复跟随默认分支。

```bash
teamai pull --team-ref your-benchmark-branch
teamai review --branch your-benchmark-branch
```

分支检查验证 YAML 和配置结构，无需调用模型。正式运行时，在已安装并登录所选工具的一次性 CI 运行器或容器里，先按上面的步骤同步套件，再从同一业务项目检出目录运行以下命令。

```bash
teamai benchmark run skill-benchmark --sandbox
```

实际运行会调用模型执行任务，并根据 `successCriteria` 评分。示例的仓库 URL 和提交 SHA 都是占位值，运行前需替换。

[TeamAI CLI 官方 Benchmarks 指南](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/benchmarks.md)
