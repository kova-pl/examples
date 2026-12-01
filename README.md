# kovar-example

展示 **Kovar 编程语言（`.kova`）** 在真实服务端与基础设施场景下的工程长相与惯用法（Idiomatic Kovar）。

每个子目录是一个独立可编译、可做确定性仿真测试（`kovarc test --sim`）的完整项目：

| 目录 | 场景定位 | 重点展示的 Kovar 语言与标准库特性 |
| :--- | :--- | :--- |
| [`01-admin-backend`](./01-admin-backend) | **管理平台后端**（注册/登录/刷新令牌、RBAC 鉴权、SQLite WAL、审计日志） | `@value` DTO + `@json`/`@validate` 编译期派生、`SecretBytes` 口令防泄漏、`argon2id` + Ed25519 Token、`@context_value` 强类型身份注入、`std.sql` + `sql"..."` 防注入模板、显式 `DbTx` + `defer` 幂等回滚 |
| [`02-ai-gateway`](./02-ai-gateway) | **微内核 AI 网关**（OpenAI 兼容 `/v1/chat/completions`、SSE 流式透传、Peak-EWMA 对冲路由、脚本插件沙箱） | 无 `async/await` 染色有栈协程、`HttpResponse.stream` + `SseWriter`、HTTP/2 `RST_STREAM` 端到端级联取消、`task.race` 尾延迟对冲（Hedging）、`LimitMgr` 插件级内存硬配额、`std.cache` W-TinyLFU + `CopyFrom` 跨 `MemManager` 安全晋升 |

## 目录结构

```text
kovar-example/
├── mod.kova                         # 工作区级单文件治理与能力门禁配置
├── scripts/publish_private_repo.sh  # 一键创建 GitHub 私有仓库并推送
├── 01-admin-backend/                # 示例 1：带鉴权与 SQLite 的管理平台后端
│   ├── mod.kova
│   ├── src/
│   │   ├── main.kova                # Runtime.boot 根装配、HttpMgr 与优雅停机
│   │   ├── schema.kova              # SQLite WAL 调优与内嵌迁移
│   │   ├── domain.kova              # @value DTO、Patch[T] 局部更新与错误联合
│   │   ├── auth.kova                # Argon2id、Ed25519 令牌与 @context_value 中间件
│   │   ├── repo.kova                # sql"..." 强类型查询与显式 DbTx 事务仓储
│   │   └── handlers.kova            # 注册/登录/刷新/RBAC 用户管理与审计接口
│   └── tests/
│       └── admin_sim_test.kova      # TestServer + SimFs 端到端确定性集成测试
└── 02-ai-gateway/                   # 示例 2：高性能微内核 AI 网关
    ├── mod.kova
    ├── src/
    │   ├── main.kova                # 数据面 (:8080) 与管理诊断面 (:9090) 双端口引导
    │   ├── protocol.kova            # OpenAI 协议模型与 @view 零拷贝 SSE 行解析
    │   ├── balancer.kova            # 无 E0611 持锁挂起的 Peak-EWMA + Hedged 路由器
    │   ├── plugin.kova              # LimitMgr(2.mb) 隔离的 kovar-script 插件管线
    │   └── proxy.kova               # W-TinyLFU 精确缓存、SSE 流式转发与断流取消联动
    └── tests/
        └── gateway_sim_test.kova    # sim.Universe 尾延迟毛刺对冲与零内存泄漏仿真
```

## 快速验证命令（Kovar 工具链）

```bash
# 1. 静态语义与跨 MemManager 借用/锁挂起 (E0611) 检查
kovarc check ./...

# 2. 运行确定性仿真测试（零真实端口占用、虚拟时钟与 SimFs 掉电/故障验证）
kovarc test ./01-admin-backend
kovarc test ./02-ai-gateway

# 3. 极速 Debug 原生轨道运行
kovarc run ./01-admin-backend
kovarc run ./02-ai-gateway
```
