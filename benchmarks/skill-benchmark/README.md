# Skill 基准测试最小模板

`with-skill` 使用已同步的团队资源，`without-skill` 仅排除指定的 Skill。两组共用工具、角色、起始提交、任务和验收标准。默认每组跑一次，同一套验收标准只评估交付结果。

## 替换模板

1. 在 `SUITE.yaml` 把 `repo` 换成可克隆的业务仓库 URL，把 `arms[1].team.without` 换成目标 Skill 在 TeamAI 资源仓库中的路径，例如 `skills/dev/noop-test`。按需调整 `defaults.tool` 和 `defaults.role`，确保该工具和角色能收到目标 Skill。保证待测 Skill 仅由 TeamAI 下发，避免业务仓库或工具的用户级配置向两组提供另一份副本。
2. 在 `tasks/task-001.yaml` 填写业务仓库中可获取的 40 位 `startingCommit`，替换示例 `title`、`prompt` 和 `successCriteria` 内的任务专项标准。把专项标准写成能从回复或文件中直接核对的条件。两组使用同一份提示和标准。

## 校验与运行

先把填好的配置提交并推送到 GitHub 团队仓库的一个分支。在一次性 CI 运行器或容器里安装 TeamAI CLI 和所选工具，并登录该工具。克隆 `SUITE.yaml` 的 `repo` 指向的业务仓库，确认该检出能拿到 `startingCommit`。在业务仓库检出目录中，按工作区范围接入 TeamAI。

```bash
teamai init https://github.com/2842530297/teamai.git --provider git --scope workspace --role dev --agent codex
```

如果 `defaults.tool` 或 `defaults.role` 已变更，相应替换示例里的 `--agent` 或 `--role`。运行环境要使用独立的用户目录。若同一用户下已按用户范围接入这个团队仓库，CLI 会拒绝固定分支和运行基准测试。在该用户下换目录或仅关闭工作区继承，仍会遇到同仓库的用户范围安装冲突。

在同一个业务仓库检出目录中执行以下命令。把 `your-benchmark-branch` 换成你已经推送的实际配置分支。如果配置已合入 `master`，可以运行 `teamai pull` 和 `teamai review --branch master`。

```bash
teamai pull --team-ref your-benchmark-branch
teamai review --branch your-benchmark-branch
```

分支检查验证 YAML 和配置结构，无需调用模型。检查通过后，在同一检出目录运行基准测试。

```bash
teamai benchmark run skill-benchmark --sandbox
```

实际运行会调用模型执行任务，并根据 `successCriteria` 评分。示例的仓库 URL 和提交 SHA 都是占位值，运行前需替换。

如果提示找不到分支，先在 GitHub 确认已推送填好的配置，再检查上一条 `teamai pull --team-ref` 是否成功。

[TeamAI CLI 官方 Benchmarks 指南](https://github.com/Tencent/teamai-cli/blob/main/docs/guide/benchmarks.md)
