# OpenTenBase AgentX v5.1.4 · 2026-12-28

AgentX 通过 pg 适配器连接 PostgreSQL 或 OpenTenBase。
AgentX connects to PostgreSQL or OpenTenBase through the pg adapter.

### Core updates / 核心升级

- 同一任务轮次中，工具可以复用已验证的上下文准备结果。复用前核对权限、分支、来源修订和工具输入。知识检索合并关键词与标题查询，保留各自的排序和数量上限。
- Tools can reuse validated context preparation within a task turn. Permissions, branch, source revisions and tool inputs are checked before reuse. Keyword and title retrieval share one database round trip and retain separate rankings and limits.

### Fixes / 问题修复

- 修复首次配置 PostgreSQL 时数据库名写入错误字段的问题，默认端口沿用所选模板。
- The PostgreSQL setup wizard now writes the database name to the field read by the adapter and preserves the selected template’s default port.

### Upgrade / 升级

- 从 v5.1.3 升级前请备份数据库、配置和密钥。升级程序复核既有迁移账本和校验值，再新增会话轮次表。
- Back up databases, configuration and keys before upgrading from v5.1.3. The installer verifies the previous migration ledger and checksums before adding the conversation turn table.
