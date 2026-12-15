---
title: "TeamAI 孤儿经验分支沿用 GitHub 仓库写权限"
author: "947046599"
date: 2026-12-15
tags: [teamai, github, git, workflow]
---

## 孤儿分支的权限

`teamai-learnings` 的孤儿历史从一个无父提交起步，用于将团队经验与主分支历史分开。GitHub 仍按目标仓库的权限判断推送请求。公开仓库的孤儿分支同样要求写权限。 [Git 孤儿分支文档](https://git-scm.com/docs/git-checkout) [GitHub 个人仓库权限](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/repository-access-and-collaboration/permission-levels-for-a-personal-account-repository)

GitHub 个人仓库的协作者写权限作用于仓库。分支保护可以要求已有写权限的协作者通过审核、通过状态检查，或满足其他分支条件。受保护分支的推送名单以已有仓库写权限为前提。 [GitHub 分支保护规则](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/managing-protected-branches/about-protected-branches)

## 投稿与发布确认

- 已有上游写权限且分支规则允许直接推送时，运行 `teamai contribute --file <经验文档> --title <标题>`。TeamAI 0.31 先将文档加入本地待发布队列，再尝试推送。若推送失败，文档留在队列中。确认经验已发布时，在上游 `teamai-learnings` 中核对目标文档。
- 上游只读且允许 fork 时，从上游 `teamai-learnings` 的最新提交创建 fork 中的投稿分支，只提交经验文档，再向上游 `teamai-learnings` 发起拉取请求。这条投稿路径使用现有权限，合并后再核对上游文件。 [GitHub 从 fork 创建拉取请求](https://docs.github.com/en/pull-requests/how-tos/create-pull-requests/creating-a-pull-request-from-a-fork)
