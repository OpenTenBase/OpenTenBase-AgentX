# OpenTenBase AgentX v5.1.1 · 2026-12-17

- Bundled Linux x86-64 Python 3.14 runtime and offline PostgreSQL dependencies, verified before startup.
- Added selectable 7-day and 14-day usage trends with incomplete pricing and row-limit indicators.
- Fixed unknown model prices being presented as zero.
- Linux native Agent activation now waits for observed sandbox namespace and cgroup evidence. The database UID/GID lease is applied inside the bubblewrap user namespace, while systemd DynamicUser and a private StateDirectory isolate host identity and per-instance files without modifying system account databases.
- 本机 Linux Agent 激活前会核对实际沙箱命名空间与 cgroup 证据。数据库 UID/GID 租约应用于 bubblewrap 用户命名空间；systemd DynamicUser 和私有 StateDirectory 隔离宿主身份和实例文件，不修改系统账号数据库。
