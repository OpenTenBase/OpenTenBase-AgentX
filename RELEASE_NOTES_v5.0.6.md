# OpenTenBase AgentX v5.0.6

打包日期 / Packaging date · 2026-12-08

从 v5.0.5 升级前先备份 PostgreSQL 数据库。使用新包执行 `upgrade --from-version 5.0.5`，再用 `verify` 核对终点迁移 127。重启后，原 Agent 可读取自己的任务和步骤、查看已保存的步骤创建时间，并继续完成任务。迁移 126 为新委派保存 UTC 截止时刻，可区分夏令时回拨时重复的本地时间。历史委派沿用原先记录的本地时间。迁移 127 根据原会话、工作区和 Agent 的匹配关系，将缺少分支引用的旧检查点重新关联到活动分支。工作区 SDK 交接可传入 `expected_session_id`（空工作区传 `None`）。响应丢失后可用原条件重试，前序会话已变更时请调用 `recover_workspace` 核对。Gateway 频道事件可用本页末条消息 ID 作为 `before` 继续读取。

Back up the v5.0.5 PostgreSQL database. Run `upgrade --from-version 5.0.5` with the new package and use `verify` to confirm migration 127. After restart, the original Agent can read its task and steps, see their stored step creation times and finish the work. Migration 126 preserves the UTC instant of new delegation deadlines across repeated local hours. Existing deadlines retain their recorded local time. Migration 127 reconnects legacy checkpoints to their active branch when their session, workspace and Agent establish ownership. SDK callers can pass `expected_session_id` (use `None` for an empty workspace) and reconcile stale retries with `recover_workspace`. To continue paging Gateway channel events, pass the last message ID as `before`.

工作区 SDK 在同一事务中完成交接。中断会回滚本次交接，并发交接按工作区顺序执行。创建委派时会拒绝已经到期的截止时间；含时区的时间按对应时刻生效，无时区的时间按数据库会话当地时间解释。

Workspace SDK handoffs commit in one transaction. An interrupted handoff rolls back, and concurrent handoffs on one workspace execute in sequence. Delegation creation rejects elapsed deadlines. Timestamps with an offset identify an absolute instant; timestamps without an offset use the database session's local time.

从检查点创建并行分支或交接分支时，分支树与属性图会指向该检查点所属的父分支。迁移 125 会依据同一工作区的分叉检查点校正历史记录。

Parallel and handoff branches now inherit their parent from the fork checkpoint. Migration 125 reconciles historical parents from checkpoints in the same workspace.

SDK 工作区交接从前序会话及其分支选择最近的可读上下文，避免引用并行分支中尚未合并的建议。上下文历史按数据库原始时间戳排序。

Workspace SDK handoffs now select the latest readable context of the predecessor session and its branch. Workspace history uses the full database timestamp.

同一会话并发保存检查点时，每次 SDK 调用都返回自己写入的记录 ID，供后续交接按 ID 回读正文。

Concurrent SDK checkpoint calls in one session now return the ID of their own write so a handoff can retrieve the corresponding content.

工作区与任务溯源按当前用户可读的节点填充查询窗口。排在前面的不可读记录不会遮住后续可读任务。

Workspace and task lineage now fill the node window with records the reader can access. Earlier inaccessible records no longer hide later readable tasks.

知识图批量筛除已停用安全域或缺少当前读者成员资格的派生条目，其余条目继续核验原始来源和修订。

The Knowledge graph filters derived entries in inactive domains or domains where a current reader lacks membership in one batch. It continues to verify original sources and revisions for the remaining entries.

记忆图读取在单次请求内复用身份权限判定，仍逐条核验当前记忆、来源链及安全域授权。

Memory graph reads reuse identity permission decisions within one request while continuing to validate each current Memory, its source chain and security-domain access.

从实体图检索关联实体时，循环关系会按同一实体编号去重，结果中排除查询起点。

Related-entity searches deduplicate entities in cycles and exclude the starting entity from the results.

在 PostgreSQL 上，审阅者从任务属性图展开已关联的 DB4A2A 派发时，可以核对发送方、接收方和快照摘要。读取上下文正文仍需相应授权。

On PostgreSQL, task reviewers can follow a linked DB4A2A dispatch in the task graph to verify the sender, receiver and snapshot digest. Reading the context body requires its own authorization.

传统智能体管理页可分页加载注册表，查看有权访问的活跃会话和协作记录。请求失败时，页面保留已有记录并提供重试入口。

The legacy Agent Dashboard pages through the registry and shows authorized active sessions and collaborations. If a request fails, the page retains the loaded records and offers a retry.

按授权范围查询实体图时，服务将当前读者身份绑定到可见性条件，并在读取实体详情或遍历关系时检查起点与相邻实体。

Scoped entity graph reads bind the current reader to the visibility filter and check the starting entity and its neighbors when opening details or traversing a relationship.

兼容管理页面使用当前 Dashboard 会话的 CSRF 凭据提交表单。恢复暂停的分支会创建一个会话，重复恢复保留该会话；已关闭的分支拒绝恢复，对不存在的分支执行状态操作返回 404。

Legacy management forms submit the current Dashboard session’s CSRF token. Resuming a paused branch creates one session and repeating the request keeps that session. Closed branches reject resume requests, and state changes on missing branches return 404.

分支上下文链默认返回最早的 50 条记录，按入库时间和上下文 ID 稳定排序。分支统计显示实际会话数。标记经验时会返回已保存的知识 ID；提取经验可先预览错误记录和最近一条摘要，确认后可沿来源关系回查上下文。

Branch history opens on the earliest 50 contexts, ordered by their stored timestamps and IDs. Branch statistics include the recorded session count. Saving a lesson returns its Knowledge ID. Extraction previews error contexts and the latest summary, then links confirmed lessons to their source contexts.

PostgreSQL 工作区交接将来源会话记录在分叉检查点中。受托审阅者可以从分支沿交接会话查看有权读取的前序会话。

PostgreSQL workspace handoffs record the originating session on the branch-point context. An authorized reviewer can follow a branch to its handoff session and readable predecessor.

Task 与 Loop 只推进所绑定 Graph Run 的节点。恢复 PostgreSQL 数据副本后，服务校验已保存的 Agent 登录凭据是否指向当前库。

Task and Loop transitions claim nodes from their bound Graph Run. After a PostgreSQL database is restored, the service checks that stored Agent credentials refer to the current database.

管理员撤销 Agent 的 `knowledge.read` 后，已有 Gateway 令牌再次读取知识时返回 HTTP 403。同名 PostgreSQL 数据库重新部署后，新注册的 Agent 如与原有登录角色重名，会获得独立角色。

Revocation of `knowledge.read` takes effect on the next Gateway read with an existing token. A new Agent in a redeployed PostgreSQL database receives a separate login if its role name is already in use by a previous installation.

已登记的 Agent 可使用自己的令牌读取本人任务的属性图。Agents can query their own task evidence via `GET /api/gateway/lineage/TASK/{object_id}` with current `tasks.read` and `graphs.read` permissions.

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

## 缺陷修复与稳定性改进 / Defect fixes and reliability

- 修复权限委派数据范围校验导致的 HTTP 503。无效 DB4A2A 引用或分支请求返回 HTTP 400。
- 修复工作区交接回滚、前序会话检查、并发检查点回读、分支父级关联、历史排序和重复恢复行为。
- 修复任务溯源查询窗口被不可读记录占用、循环实体重复结果、知识撤权未及时作用于已有令牌，以及数据库恢复后的 Agent 登录冲突。
- Graph 节点状态绑定具体运行，并在 Worker 领取就绪节点前保持准确的 A2A 状态。
- 修复兼容 Dashboard 表单提交，并为 Agent 活动提供分页与失败重试。
- 包内实时数据库验证器现在可识别已登记在早期 5.0.x 版本中的迁移记录，并继续核验状态、校验和及数据库对象。
- 退出 Graph 页面时取消待执行的布局调整。OpenAPI 操作标识保持唯一，历史兼容路径仍可调用。
- 修复 Dashboard 重新登录后新会话与 CSRF 凭据不匹配导致的 HTTP 403。

- Fixed HTTP 503 during permission-delegation data-scope validation. Invalid DB4A2A references or branch requests return HTTP 400.
- Fixed workspace-handoff rollback, predecessor-session checks, concurrent checkpoint readback, branch-parent links, history ordering, and repeated-resume behavior.
- Fixed unreadable records consuming task-lineage query windows, duplicate results in cyclic entity traversal, Knowledge revocation for existing tokens, and Agent login conflicts after database restoration.
- Graph node state is bound to a specific run, and A2A status remains accurate while ready nodes await a Worker.
- Fixed legacy Dashboard form submission and added pagination and retry for Agent activity.
- The packaged live database validator now recognizes migration rows recorded under earlier 5.0.x versions while continuing to verify status, checksum and database objects.
- Leaving the Graph page cancels pending layout work. OpenAPI operation identifiers are unique, and legacy compatibility routes remain callable.
- Fixed HTTP 403 after Dashboard re-login by keeping the new session cookie and its matching CSRF token together.

## 核心升级内容 / Core upgrades

- 外部 Agent 可用自己的令牌回读授权学习资料和知识，分别记录工作检查点、回执和私有记忆。External Agents can read authorized learning material and Knowledge with their own token and record checkpoints, receipts and private Memory separately.
- Dashboard 和 Portal 在登录前后显示运行底座。Gateway 频道事件可从上一页末条消息续读。Dashboard and Portal show the selected backend. Gateway Channel events can resume from the last message on the previous page.
- 获授权的复核人员可追溯任务输入、分支、执行与业务回执。分支合并记录共同分叉点、逐项决定及检查点。Authorized reviewers can trace task inputs, branches, execution and business receipts. Branch merges record the common fork, per-item decisions and the resulting checkpoint.

- 管理频道保留拒绝原因，命令补全插入可编辑草稿。The management Channel retains rejection reasons and inserts editable command drafts.

[中文部署指南](docs/deployment_zh.md) · [Deployment guide](docs/deployment.md)
