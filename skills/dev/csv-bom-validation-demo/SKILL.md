---
name: csv-bom-validation-demo
description: 用合成样本验证 PowerShell 严格比较 CSV 首字段时的 UTF-8 BOM 处理。适用于复现首列表头看似相同却比较失败的问题。
---

# 验证 CSV 首字段的 UTF-8 BOM 处理

1. 在 PowerShell 中执行 `./scripts/verify-csv-bom.ps1`。
2. 核对直接解码结果。无 BOM 样本通过，带 BOM 样本失败。
3. 核对启用 BOM 检测后的结果。两组首字段均通过 Ordinal 比较。

脚本只在内存中生成两组数据。复现原理和适用范围见 [操作说明](references/bom-verification.md)。

