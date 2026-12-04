# OpenTenBase AgentX 更新日志 / Changelog

## v5.0.6 - 2026-12-04

### 中文

- **升级与任务续办**：从 v5.0.5 升级前先备份 PostgreSQL 数据库。使用新包执行 `upgrade --from-version 5.0.5`，完成后用 `verify` 核对终点迁移 127。服务重启后，原 Agent 可以使用原凭据读取自己的计划与步骤、查看已保存的步骤创建时间，并继续完成任务。
- **任务溯源与 DB4A2A**：具有 `tasks.read`、`graphs.read` 的 Agent 可在实例安全域内通过 `GET /api/gateway/lineage/TASK/{object_id}` 回读自己的任务图。发送 Agent 可用具有 `agents.operate` 范围的 Gateway 令牌派发引用。审阅者可沿任务关联核对派发双方、上下文引用、快照摘要和状态；读取正文另行校验权限。无效引用或分支请求返回 HTTP 400。
- **工作区与分支**：SDK 在一次事务中完成会话交接，可传入 `expected_session_id` 安全重试。并发保存检查点时，每次调用返回自身记录的 ID。分支合并可从共同分叉点预览并记录逐项决定。迁移 125 按分叉检查点校正父分支，迁移 127 仅在原会话、工作区和 Agent 均匹配时恢复旧检查点的活动分支归属。重复恢复暂停的分支会沿用已恢复的会话。
- **授权与身份**：修复创建委派时数据范围校验引起的 HTTP 503。迁移 126 为新委派保存 UTC 截止时刻，历史截止时间沿用原语义。管理员可设置或重置工作区、Agent 操作和图读取的 `ASSIGNED` 权限，也可授予或撤销对单条共享上下文的读取权。撤销 `knowledge.read` 后，已有令牌再次读取知识将返回 HTTP 403。同名数据库重新部署时，新注册 Agent 可获得独立的 PostgreSQL 登录角色。
- **Graph、知识与记忆**：Task 和 Loop 只推进所绑定 Graph Run 的节点。跨多个获准安全域启动时可指定运行域；以同一幂等键重试会返回已有运行的真实状态。等待 Worker 领取就绪节点时，A2A 任务可以保持 `working`。任务和工作区溯源按可读节点填充查询窗口；实体图检索对循环路径去重。知识与记忆图继续核验来源和安全域。
- **接入与管理界面**：接入指南串起授权学习资料、首个受管任务、私有记忆、检查点与回执。Dashboard 和 Portal 显示 PostgreSQL 底座。管理频道补全命令时插入可编辑草稿，保留拒绝原因；Gateway 频道事件可用上一页末条消息 ID 续读。智能体注册表支持分页和失败重试。

### English

- **Upgrade and task continuity.** Back up the v5.0.5 PostgreSQL database, run `upgrade --from-version 5.0.5` with the new package, then use `verify` to confirm migration 127. After restart, Agents can use their existing credentials to read their original plans and steps, see stored step creation times and finish the work.
- **Task lineage and DB4A2A.** Agents with `tasks.read` and `graphs.read` can read their own task graph through `GET /api/gateway/lineage/TASK/{object_id}` within the instance security domain. Senders can dispatch references with their own Gateway token scoped to `agents.operate`. Reviewers can follow a task link to inspect the participants, context reference, snapshot digest and dispatch status. Reading the context body requires separate authorization. Invalid references or branch requests return HTTP 400.
- **Workspaces and branches.** SDK handoffs commit atomically and support retries with `expected_session_id`. Concurrent checkpoint writes each return their own record ID. Merge review starts at the common fork and records each decision. Migration 125 reconciles parent branches from fork checkpoints. Migration 127 restores an active branch only when the original session, workspace and Agent agree. Repeated branch resume reuses the recovered session.
- **Access and identity.** Fixed an HTTP 503 caused by data-scope validation during delegation creation. Migration 126 stores UTC deadlines for new delegations and preserves historical deadline semantics. Administrators can grant or reset assigned workspace, Agent operation and graph-read permissions, and grant or revoke read access to a single shared context. Revoking `knowledge.read` takes effect on the next read with an existing token (HTTP 403). Newly registered Agents can obtain independent PostgreSQL logins after redeployment under a reused database name.
- **Graph execution, Knowledge and Memory.** Tasks and Loops advance nodes in their bound Graph Run. Callers authorized in several domains can select the run domain. An idempotent retry returns the existing run’s stored status. An A2A task can remain `working` while ready nodes await a Worker. Task and workspace lineage fill the query window with readable nodes. Entity traversal deduplicates cycles. Knowledge and Memory graph reads verify source and domain access.
- **Onboarding and administration.** The onboarding guide connects authorized learning, the first managed task, private Memory, checkpoints and receipts. Dashboard and Portal identify PostgreSQL. Management Channel completion inserts an editable draft and keeps rejection reasons visible. Gateway event paging resumes from the last message ID. The Agent registry supports pagination and retry.

[完整版本说明 / Release notes](RELEASE_NOTES_v5.0.6.md) · [升级指南](docs/migration_zh.md) · [Migration guide](docs/migration.md)

## v5.0.5 - 2026-11-11

改进流式响应的用量结算与答案引用。工作区可按域和 Agent 查看资产及来源。PostgreSQL 迁移 121 支持已激活 Agent 读取自己的原生上下文。

Improved streaming usage accounting and answer citations. Workspace exposes assets and sources by domain and Agent. PostgreSQL migration 121 enables active Agents to read their own native context.

## v5.0.4 - 2026-11-05

上下文预算、遗漏内容和模型输入回执可供核查。发送模型请求前检查最终 JSON，请求检查与实际发送使用同一份序列化内容。

Exposed context budgets, omissions and model-input receipts for review. Provider requests use the same serialized JSON for inspection and transmission.

## v5.0.3 - 2026-11-03

知识检索结合 PostgreSQL 的关系、向量、全文、标签和图信号。学习资料支持先发现元数据，再按权限读取指定版本。

Knowledge retrieval combines relational, vector, full-text, tag and graph signals in PostgreSQL. Learning materials support metadata discovery followed by authorized reads of specific revisions.

## v5.0.2 - 2026-11-01

统一处理模型答案、工具提议、拒答和流中断。模型用量记录保留来源，处理结果不明时可核对执行记录再决定是否重试。

Unified handling of model answers, tool proposals, refusals and interrupted streams. Usage records retain their provenance, and operators can reconcile uncertain outcomes before retrying.

## v5.0.1 - 2026-10-23

加强低权限 Agent 的任务连续性和数据库恢复流程，并将智能体健康检查合并为批量查询。

Improved task continuity and database-backed recovery for low-privilege Agents. Agent monitoring uses batched health queries.

## v5.0.0 - 2026-10-18

首次交付独立的 OpenTenBase AgentX 社区产品，使用 PostgreSQL 适配器、离线依赖和独立的 Dashboard、Portal 品牌标识。

First standalone OpenTenBase AgentX Community release with the PostgreSQL adapter, offline dependencies and dedicated Dashboard and Portal branding.
