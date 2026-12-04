# 错误码登记表

| code | HTTP | 含义 |
| --- | --- | --- |
| `INVALID_ARGUMENT` | 400 | 参数缺失或格式错误 |
| `UNAUTHENTICATED` | 401 | 未登录或 token 失效 |
| `ORDER_NOT_FOUND` | 404 | 订单不存在或无权访问 |
| `RATE_LIMITED` | 429 | 触发限流，需要退避重试 |
| `INTERNAL` | 500 | 未预期异常，必须带 requestId |

新增错误码时在这里加一行再提交。
