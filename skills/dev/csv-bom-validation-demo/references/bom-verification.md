# CSV 表头验证

## 运行

在本目录中执行 `pwsh -NoProfile -File ./scripts/verify-csv-bom.ps1`。

| 样本 | 直接 UTF-8 解码后比较 | 探测 BOM 后比较 |
| --- | --- | --- |
| 无 BOM | True | True |
| 有 BOM | False | True |

带 BOM 的 UTF-8 前导字节为 `EF BB BF`。直接解码时，这三个字节可能作为 `U+FEFF` 留在首字段前。用启用了 BOM 探测的 `StreamReader` 读取后，继续做 Ordinal 比较，可维持字段的严格相等判断。

此例只读取合成数据中的简单表头，适合核对编码差异。处理带引号或换行的真实 CSV 时应使用 CSV 解析器。

