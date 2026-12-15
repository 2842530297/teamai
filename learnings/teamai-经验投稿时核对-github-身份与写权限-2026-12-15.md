---
title: "TeamAI 经验投稿时核对 GitHub 身份与写权限"
author: "947046599"
date: 2026-12-15
tags: [teamai, github, troubleshooting, workflow]
related:
  REFERENCES: [learnings/teamai-工作区接入与仪表盘的验证方法-2026-12-15.md]
---

## 背景

接入 TeamAI 工作区时，GitHub 成员登记曾返回 HTTP 403。后续用 GitHub CLI 查看同一仓库，确认当前账号只有 `READ` 权限。浏览器、GitHub CLI 和应用连接器各自维护登录状态，浏览器中显示的账号只能说明浏览器当前使用的身份。

## 投稿步骤

1. 在将要执行投稿的终端运行 `gh api user --jq '.login'`，确认 GitHub CLI 实际使用的账号，再用 `gh repo view <owner>/<repo> --json viewerPermission` 查询该账号在上游的权限。收到 403 时，重新核对这两项，并沿用用户指定的投稿身份。
2. 如果上游只读，且该账号已有可写的 fork，以最新的上游 `teamai-learnings` 提交为起点，在 fork 创建独立分支，只提交本次的经验 Markdown 文件。向上游发起拉取请求，目标分支为 `teamai-learnings`，来源分支为该账号在 fork 中创建的分支。
3. 从远端读取提交和拉取请求元数据，核对提交的作者与提交者（author 和 committer），以及拉取请求的目标与来源（base 和 head）。文档合并到上游 `teamai-learnings` 后，启用了团队经验同步的成员可在下一次 `teamai pull` 获取它。
