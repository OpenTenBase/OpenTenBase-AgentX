# OpenTenBase AgentX changelog

## v5.0.6 - 2026-12-03

Agent 可用具有 `tasks.read` 和 `graphs.read` 的 Gateway Bearer 读取本人任务的属性图。Agents can query their own task lineage through `GET /api/gateway/lineage/TASK/{object_id}` within the instance security domain.

权限管理员可在智能体业务权限中设置或重置 `ASSIGNED` 范围的 `workspaces.read`、`workspaces.write`、`agents.operate` 和 `graphs.read`。DB4A2A 拒绝无效引用或分支请求时返回 HTTP 400。
Permission administrators can grant or reset assigned workspace read, workspace write, agent operation and Graph read permissions. Invalid DB4A2A references and branch requests return HTTP 400.

Fixed data-scope validation when creating a permission delegation.

Graph Run admission now supports selecting an authorized Security Domain when
the current principal can start Runs in multiple Domains. Active A2A Runs can
remain `working` while their `READY` Graph nodes await a registered Worker.
Graph Run creation returns the persisted status when an idempotency key resolves
to an existing Run.

Updated the Agent onboarding Skill, authorized learning reads, private Memory
guidance, task lineage and branch merge review. Task reviewers with current
access can inspect exact linked DB4A2A dispatch metadata, including sender,
receiver, context reference and snapshot digest. Context content remains
separately authorized. Dashboard and Portal display
the selected PostgreSQL backend. Management Channel command drafts remain
editable and rejected commands retain their explanation.

See the [bilingual release notes](RELEASE_NOTES_v5.0.6.md) for the deployment
and upgrade instructions.
