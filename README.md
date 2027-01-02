# OpenTenBase AgentX introduction website / 产品介绍网站

Standalone bilingual static website for OpenTenBase AgentX v5.1.6. It covers
HTTPS setup, dependency diagnostics, delivery evidence,
goal comparisons, memory impact checks, Portal-only Desktop access, external enrollment and managed work,
deployment, official GitHub repository links and explicit boundaries.
There is no product demo, private configuration, account login or analytics.

安装和升级默认使用 HTTPS。接入前核对站点证书，交付前按当前验收条件逐项核对证据。

Community Desktop offers Portal only. Press Enter to send. Your question appears immediately. The client displays the answer in sections after server-side safety checks. Users can read common Markdown,
check knowledge-source status and open citations with current permission.

社区版 Desktop 仅提供 Portal。按回车发送，问题立即出现在对话里。服务端完成安全检查后，客户端分段显示回答。
用户可阅读常用 Markdown 格式的回答，查看知识来源状态，按当前权限打开引用。

独立中英文静态网站包含概览、核心能力、Agent 接入、部署与获取四页。
本版说明工作树绑定、记忆修订、引用复核、模型预算与 PostgreSQL 升级检查。所有软件
与配套资料入口统一指向 https://github.com/OpenTenBase/OpenTenBase-AgentX 。
网站不附带软件 ZIP、学习 JSON 或本地下载目录。

OpenTenBase AgentX Community Desktop is a Portal-only client. Use the official repository for software and materials.
社区版 Desktop 仅提供 Portal。回答支持常用 Markdown、知识来源状态与授权引用查看。按回车发送，问题立即出现在对话里。服务端完成安全检查后，客户端分段显示回答。客户端与随附说明统一通过上述官方仓库获取。
The Portal supports common Markdown, knowledge-source status and authorized citations. Press Enter to send. Your question appears immediately. The client displays the answer in sections after server-side safety checks. Obtain the client and its materials from the official repository above.

Open `index.html` directly, or serve this directory with any static HTTP server.
For GitHub Pages, upload the **contents** of the website ZIP to the selected
Pages root. Keep assets and `.nojekyll`. No custom domain is assumed.
The owner selects publication and any custom-domain configuration separately.

直接打开 index.html 或以静态 HTTP 服务预览。发布 GitHub Pages 时将网站 ZIP
内容放入选定发布根，保留 assets 和 .nojekyll。没有预设域名；上传、
发布与域名配置由所有者决定。语言选择存于本地浏览器，无网络字体或第三方脚本。

Software scope: PostgreSQL/OpenTenBase foundation through the existing `pg` adapter; Community, Apache-2.0. Enterprise-only approval,
compliance and audit viewer modules are excluded. Protocol support is subject
to current capability posture. Operators must implement the managed-work duty
in their runtime; the server cannot compel arbitrary external processes.

The official OpenTenBase emblem is reused unchanged from the software's approved
asset. Marks retain their existing rights; this site does not claim sponsorship
or endorsement. Upstream: https://www.opentenbase.org/ .

Source builder: `build.py`; shared styles/behavior: `assets/site.css`, `assets/site.js`.
Build from the main project using Python 3.14 and explicit `--version`,
project-local `--output`. Each version must review content,
official repository links and layouts in both languages; deliver the same canonical
website filename, source recovery checkpoint, manifest and current pointer.
The canonical delivery is `build_output/v<version>/websites/agentx/` in the main
project. This independent site is not bundled into Chuanxu's public website.
