# OpenTenBase AgentX v5.1.2 · 2026-12-20

### Core updates / 核心升级

- Operators can set separate encryption policies for configuration, Graph state and replay. Package and Graph verification support traditional, hybrid and post-quantum signature policies. Both signatures must verify under the hybrid policy.
- 配置、Graph 状态与回放可分别设置加密策略。软件包与 Graph 支持传统、混合及后量子签名策略，混合策略要求两份签名均通过校验。

- AgentX uses the pg adapter for PostgreSQL and OpenTenBase. Dashboard readiness shows the local policy and observed transport state. Portal retains its own sessions and access scope.
- AgentX 通过 pg 适配器使用 PostgreSQL 和 OpenTenBase。Dashboard 展示本地策略及已观测的传输状态。Portal 保留独立会话与访问范围。

### Fixes / 修复

- PostgreSQL Agent login provisioning and renewal now exclude the five cryptographic control tables from runtime permissions.
- PostgreSQL 创建或更新 Agent 登录身份时，运行角色不再获得五张密码管理表的访问权限。

- Agent Pool enrollment checks the receipt, host policy and storage mount at activation. Enter bootstrap tokens at the hidden prompt or pipe them with `--token-stdin`. A replacement token takes over heartbeats only after activation.
- Agent Pool 激活时复核签到记录、主机策略和存储挂载。引导令牌可在隐藏提示中输入，也可使用 `--token-stdin` 从管道读取。新令牌激活后，旧令牌停止接收心跳。

- A confirmed drain transfers only pending work that has never started. Claimed work with an expired lease follows the existing reconciliation process. A revoked A2A endpoint cannot claim new work, renew an existing lease or publish a late result.
- 节点排空经审批后只转移尚未启动的待处理任务。已领取但租约过期的任务进入原有核对流程。撤销 A2A 端点后，禁止领取、续租和提交迟到结果。

- Graph results hide encrypted state even when the original field schema is unavailable. Importing another workflow version preserves its edge references.
- Graph 结果在缺少原始字段定义时仍隐藏加密状态。再次导入工作流版本时保留该版本的连线引用。

### Upgrade guidance / 升级说明

- Back up the database, configuration and historical keys. Upgrade from v5.1.1 and verify migration 131 using the [migration guide](docs/migration.md). Native runtime testing covers Linux x86-64 only.
- 备份数据库、配置及历史密钥，从 v5.1.1 升级，按[迁移指南](docs/migration_zh.md)核验迁移 131。原生运行时测试仅覆盖 Linux x86-64。
