# OpenTenBase AgentX v5.1.4 · 2026-12-28

AgentX 通过 pg 适配器连接 PostgreSQL 或 OpenTenBase。
AgentX connects to PostgreSQL or OpenTenBase through the pg adapter.

### Core updates / 核心升级

- 同一任务轮次中，工具可以复用已验证的上下文准备结果。复用前核对权限、分支、来源修订和工具输入。知识检索合并关键词与标题查询，保留各自的排序和数量上限。
- Tools can reuse validated context preparation within a task turn. Permissions, branch, source revisions and tool inputs are checked before reuse. Keyword and title retrieval share one database round trip and retain separate rankings and limits.

- 外部 Agent 可为项目工作树绑定任务、分支和下一步便笺。换框架时重新认证，核对原始目标和检查点。未决发送需先对账。
- External Agents can link a project worktree to a task, branch and next-action note. Authenticate again when switching frameworks and review the original goal and checkpoint. Reconcile uncertain sends before continuing.

- 个人、项目和团队可按规则预览工作便笺并提交记忆候选。规则可撤销或回退。本人可修订或逻辑遗忘记忆，保留受控历史。获授权恢复时创建新版本。
- Personal, project and team rules support note previews and memory proposals for review. Rules can be revoked or rolled back. Owners can edit or withdraw memories while retaining controlled history. Authorized recovery creates a new version.

- 模型网关返回所选渠道的配置编号和版本。向量请求可按实际编码字节分批，后台作业在发送结果未确认时暂停，等待对账。
- The model gateway reports the selected provider profile and version. Embedding requests can be split by encoded byte size. Background jobs pause for reconciliation when dispatch outcomes are uncertain.

### Fixes / 问题修复

- 修复首次配置 PostgreSQL 时数据库名写入错误字段的问题，默认端口沿用所选模板。
- The PostgreSQL setup wizard now writes the database name to the field read by the adapter and preserves the selected template’s default port.

### Upgrade / 升级

- 从 v5.1.3 升级前请备份数据库、配置和密钥。升级程序复核既有迁移账本和校验值，再新增会话轮次表和工作树绑定表。
- Back up databases, configuration and keys before upgrading from v5.1.3. The installer verifies the previous migration ledger and checksums before adding tables for conversation turns and worktree bindings.
