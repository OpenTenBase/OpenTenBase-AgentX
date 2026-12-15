# OpenTenBase AgentX v5.1.0 · 2026-12-15

### 知识与办公协作 / Knowledge and office work

- Dashboard 在智能体管理中分设 Agent 模板和专家模板。前者用于业务 Agent 申请，后者用于 Portal 会话。两类模板均支持直接输入、下载范例、导入纯文本、发布、回滚和停用。已有会话保留原版本绑定。
- Dashboard separates Agent templates for provisioning from expert templates for Portal chats. Both support direct editing, sample downloads, plain text import, publishing, rollback and retirement. Existing chats retain their version bindings.
- 频道在服务端确认发送后显示消息，独立刷新成员和摘要。Portal 聊天工具栏移除了工作交接入口。
- Channels display confirmed messages independently of member and summary refreshes. Portal chat omits the work handoff shortcut.
- Portal 新会话默认不选择专家，也可选写作、数据分析、办公或可见的企业专家。会话沿用选定的模板版本，使用时复核权限。选择专家不会创建 Agent 或增加授权。
- Portal starts ordinary chats by default. Users can choose writing, analysis, office or a published business expert. Chats retain the selected version and recheck access. Selection creates no Agent and grants no permissions.
- Dashboard 模板正文可直接编写，或在本地导入 UTF-8 TXT、Markdown。可下载中英文文件范例，核对后手动保存草稿。
- Dashboard supports direct editing and local UTF-8 TXT or Markdown import. Download bilingual examples and review the text before saving a draft.

- Portal 与 Dashboard 可选择检索策略并核对命中信号、来源、关系证据和降级原因。创建办公 Agent 时，申请绑定具体模板版本，仍须经过权限和审批检查。
- Portal and Dashboard show which retrieval signals matched, with sources, relationship evidence and fallback reasons. Office Agent requests bind to a specific template version and retain authorization and approval checks.
- 管理员可发布、回滚和停用模板。大屏中的 Agent、任务及模型用量明细按已发布范围和当前权限读取。
- Administrators can publish, roll back and retire templates. Wallboard details for Agents, tasks and model usage respect published scope and current permissions.

### 修复 / Fixes

- 切换查询、检索策略或知识详情时，旧请求的迟到响应不再覆盖新内容。停用模板后，已有 Agent 保留版本绑定。
- Late responses no longer replace current results after a query, strategy or detail change. Existing Agents retain their version binding when a template is retired.

### 升级 / Upgrade

- 从 v5.0.8 升级前备份配置和数据库。升级后核验 PostgreSQL 迁移 130 与历史模板绑定。
- Back up the configuration and database before upgrading from v5.0.8. Verify PostgreSQL migration 130 and historical template bindings after upgrading.
