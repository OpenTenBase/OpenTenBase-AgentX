# OpenTenBase AgentX v5.1.1 · 2026-12-17

### Core updates / 核心升级

- AgentX includes the Linux x86-64 application runtime, PostgreSQL driver and offline Python dependencies.
- AgentX 包含 Linux x86-64 平台运行时、PostgreSQL 驱动和离线 Python 依赖。

- The operations wallboard supports 7-day and 14-day usage views, reports incomplete pricing and identifies bounded trend coverage.
- 运维大屏支持 7 天和 14 天用量视图，提示未完整计价，并说明趋势查询范围。

### Fixes / 修复

- Unknown model prices are shown as unavailable rather than zero.
- 未知模型价格显示为不可用，不再显示为零。

- Local Linux Agent execution now reports ACTIVE only after the sandboxed process, its private namespaces and resource limits have been observed. systemd DynamicUser isolates host identity, and a private StateDirectory keeps instance files separate. AgentX remains a PostgreSQL-based product.
- Linux 本机 Agent 仅在观察到沙箱进程、私有命名空间和资源限制后才报告 ACTIVE。systemd DynamicUser 隔离宿主身份，私有 StateDirectory 分隔实例文件。AgentX 仍以 PostgreSQL 为基础。
