# 完整示例（17 个进阶项目）

与 assets/ 中的最小模板配合阅读。所有 Lua 项目根含 main.lua；工具项目用 XPK，其余是插件 PPK。以下只做语法和注明的局部模拟检查，未 Android 真机测试。

| 示例 | 类型 | 设备测试重点 |
|---|---|---|
| [focus-strict](focus-strict/main.lua) | 插件 | 真焦点、无焦点、根节点回退、空文字 |
| [page-preview](page-preview/main.lua) | 插件 | 仅本机朗读，中文截断、空页面 |
| [utf8-preview](utf8-preview/main.lua) | 插件 | UTF-8 码点数量与中文截取 |
| [list-preview](list-preview/main.lua) | 插件 | Java List 0 起始，当前页面真实标签、未命中 |
| [click-flow](click-flow/main.lua) | 插件 | 只聚焦、有限重试、回调和超时、重复调用 |
| [dialog-preview](dialog-preview/main.lua) | 插件 | 确定/取消、读屏提示、服务窗口权限 |
| [preferences-tool](preferences-tool/main.lua) | 工具 | 增加、归零、重新打开、共享数据键不冲突 |
| [layout-tool](layout-tool/main.lua) | 工具 | loadlayout、id、更新、关闭、读屏焦点 |
| [http-preview](http-preview/main.lua) | 插件 | 默认不联网；公开非敏感 HTTPS、失败及超时；TLS 限制见手册 |
| [ocr-preview](ocr-preview/main.lua) | 插件 | 默认不识别；明确授权、引擎隐私、成功/错误/超时 |

| [click-sequence](click-sequence/main.lua) | 插件 | 固定朗读、顺序及延时 |
| [click-branch](click-branch/main.lua) | 插件 | 候选回退、只聚焦 |
| [click-functions](click-functions/main.lua) | 插件 | 命名函数与直接函数、不同返回规则 |
| [editor-tool](editor-tool/main.lua) | 工具 | LuaEditor 文档与换行 |
| [expandable-tool](expandable-tool/main.lua) | 工具 | 完整五参数可展开列表构造 |
| [drawable-tool](drawable-tool/main.lua) | 工具 | LuaDrawable 回调与可读文字 |
| [ticker-tool](ticker-tool/main.lua) | 工具 | Ticker 回调、有限计数、停止及退出 |

示例中未设置的 URL、未确认 OCR 许可等保护条件不是功能故障。不要未经授权删除这些条件。不修改其他用户资源。将每个目录独立打包（见 `../references/packaging.md`），不能把整个 examples 当作解说项目安装包。
