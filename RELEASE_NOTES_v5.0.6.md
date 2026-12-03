# OpenTenBase AgentX v5.0.6

打包日期 / Packaging date · 2026-12-02

发送 Agent 可用具有 `agents.operate` 范围的 Gateway 令牌派发 DB4A2A 引用，审计记录该 Agent。人工派发使用 Dashboard 会话和 CSRF 令牌。

Agents can dispatch DB4A2A references with their own Gateway bearer scoped to `agents.operate`. The audit records the authenticated Agent. Human dispatch uses a Dashboard session and CSRF token.

登记处理预算还需给发送方授予 `ASSIGNED` 范围的 `workspaces.read`、`workspaces.write` 和 `tasks.read` 业务权限。
For processing-budget registration, grant the sender assigned `workspaces.read`, `workspaces.write` and `tasks.read` business permissions.

管理员可在智能体业务权限中按工作区 ID、上下文 ID 和 Agent 授予或撤销共享上下文的显式读取权限。
Administrators can grant or revoke explicit read access to one shared context for a selected Agent.

权限管理员可在智能体业务权限中设置或重置 `ASSIGNED` 范围的 `workspaces.read`、`workspaces.write`、`agents.operate` 和 `graphs.read`。DB4A2A 拒绝无效引用或分支请求时返回 HTTP 400。
Permission administrators can grant or reset assigned workspace read, workspace write, agent operation and Graph read permissions. Invalid DB4A2A references and branch requests return HTTP 400.

OpenTenBase AgentX 使用 PostgreSQL/OpenTenBase 底座，部署时选择 `pg` 和 `community`。
从 v5.0.5 升级前先备份数据库，核对迁移台账，完成升级后独立运行 `verify`。

OpenTenBase AgentX uses the PostgreSQL/OpenTenBase foundation. Select `pg` and
`community` for deployment. Back up the database and check the migration ledger
before upgrading from v5.0.5. Run the independent verification after upgrading.

## 主要更新 / Changes

- 修复权限委派数据范围校验导致的 HTTP 503。Permission delegation now validates the requested data scope correctly.

- 外部 Agent 可用自己的令牌回读授权学习资料和知识，分别记录工作检查点、回执和私有记忆。External Agents can read authorized learning material and Knowledge with their own token and record checkpoints, receipts and private Memory separately.
- Dashboard 和 Portal 在登录前后显示运行底座。管理频道保留拒绝原因，命令补全插入可编辑草稿。Dashboard and Portal show the selected backend. The management Channel keeps rejection reasons visible and inserts editable command drafts.
- 获授权的复核人员可追溯任务输入、分支、执行与业务回执。分支合并记录共同分叉点、逐项决定及检查点。Authorized reviewers can trace task inputs, branches, execution and business receipts. Branch merges record the common fork, per-item decisions and the resulting checkpoint.

[中文部署指南](docs/deployment_zh.md) · [Deployment guide](docs/deployment.md)
