---
name: develop-jieshuo
description: 为解说（Jieshuo）Android 读屏开发、修改、调试和打包 Lua 插件、普通指令、手势绑定及功能脚本、独立扩展工具、普通语音指令、超级语音指令；查询解说专有 service 方法、LuaJava、Android 节点与控件、网络和异步接口、内置 com.androlua / com.luajava 类与 service.click(t) 点击引擎。用户要求解说插件、指令、手势、工具、超级语音、ppk、xpk、vpk、gpk 或相关修复时使用。不用于其他自动化平台。
---
# 解说开发 Skill 2.1.0

资料标识：JIESHUO-DEV-2.1.0；运行时基线：JIESHUO-LUA-5.3.3（定制扩展）。这两个标识用于核对资料版本，并非软件版本号或访问证明。

## 必须遵守的开发约束

- 解说插件、方案内手势功能、扩展工具、超级语音项目以 **Lua** 为运行入口。普通指令与普通语音指令使用解说专用步骤文本。仅配置手势绑定时不必写代码。
- 禁止将 JavaScript、TypeScript、Node.js、React、Python、Auto.js、浏览器 DOM 或普通 Android Java 工程替代解说项目入口。Lua 可借助 LuaJava 调用经过核对的 Java/Android 类和方法；调用 Java 不等于交付 Java 工程。辅助检查、打包脚本可用 Python。只有用户明确要求 WebView 内容时才讨论局部 HTML/JS，主入口仍为 Lua。
- 必须实际读取本次任务所需的运行约定、接口参考、模板正文。如果只能看到 URL、标题或搜索摘要，不能声称加载成功。无法访问时明确说明并请用户上传完整 Skill ZIP 或对应任务文本；不得凭猜测编写解说专用接口。已读取部分支持的独立任务可先做，缺资料的部分列为待核实。
- 参考手册标记“行为核对”的接口是推荐起点；仅有公开声明的条目只用于候选查询，不是可用 API 白名单。不得仅凭方法名、重载、Android 或 AndroLua 一般经验保证当前解说版本可调用。
- 处理空节点、无文字、权限、服务未连接、错误重载和异步失败；按实际类型使用 `service`/`activity`，不要假定插件拥有 Activity。Lua 优先使用标准 5.3 写法（显式 then/do）；解说的定制 continue/switch 等语法可用但不能用标准 luac 作为最终判定。Java 方法使用点调用，例如 `service.speak(text)`。Java 集合从 0 起，Lua 表从 1 起，指令 `#1` 另有自己的规则。
- 仅操作用户明确授权的对象与数据。不扫描、上传无关内容，不读取或修改解说账户、授权、全局设置来绕过限制。不执行网络内容、语音文本、剪贴板文本作为代码；不自动确认支付、删除、发送等重要操作。

## 两项重点能力（必须按需读取）

- 涉及 `service.click(t)`、`postClick`、`loopClick`、指令选择器或自动化多步：先读 [点击引擎导航](references/click/README.md) 及其 table、schedule、selectors、functions、coordinates、lifecycle 中对应篇。外层候选、内层顺序；直接函数不能放首步；命名函数与直接函数的返回规则不同。嵌套失败可能继续，重试和重复不能简单相乘；返回 true 非业务成功。不要只读取 Java 签名。纯字符串数组可先用 `scripts/check_click.py` 检查 JSON 等价结构。
- 涉及 `com.androlua.*` / `com.androlua.util.*` / `com.luajava.*`：先读 [AndroLua 导航](references/androlua/README.md)、[类目录](references/androlua/classes.md)、对应分类行为说明和类索引；桥接细节见 [bridge-details](references/api/bridge-details.md)。优先已有宿主对象和被核对过的公开构造，区分直接/继承成员、静态/实例、内部类/业务类。`Rhino` 的存在不是允许以 JS 替代 Lua；`LuaExpandableListAdapter` / `LuaExAdapter` 用完整 5 参数构造，`LuaFragment` 的布局初始化有缺口，不推荐。声明不等于可调用保证。

## 工作流程

1. 判定作品类型和运行时。优先选择已存在动作绑定；确认目标版本、入口、对象、文件类型；有不确定信息先用安全的最小方案处理可完成部分。
2. 按下表打开相应资料及一个真实模板。需要特定 API 时先查 `api-index.json` 和 API 分类参考；声明索引只能确认签名存在。生成前检查参数、返回值、回调、重载和版本条件。未知 API 需要更可靠资料或本机小测试。
3. 编写完整文件，避免全局状态串用。使用真实控件文字/ID，不伪造目标页面。使用有限重试，回调中重新取得当前节点。对 UI 操作、网络、OCR 等区分“启动”与“完成”；禁止循环阻塞 UI。
4. 交付作品类型、入口及文件清单、完整内容、实际可生成文件、安装/绑定、参数说明、成功/失败测试步骤。提供适当的辅助反馈，尽量不改变用户已有设置。使用 [打包说明](references/packaging.md) 和 `scripts/project.py` 检查、打包（不是运行脚本）。
5. 报告验证状态：声明核对、行为核对、语法检查、模拟测试、Android 真机验证分别说明。不得声称模拟等同真机。修复时保留原项目和用户数据，最小修改。

## 按需加载（不要一次读取所有声明索引）

| 任务 | 必读 | 模板 |
|---|---|---|
| 所有 Lua 开发 | [运行环境](references/runtime.md)、[LuaJava](references/api/luajava.md)、[Lua 扩展](references/api/lua-extensions.md) | 对应作品模板 |
| 插件、手势功能 | [service](references/api/service.md)、[节点](references/api/node.md)、[动作与反馈](references/api/actions.md)、[异步](references/api/async.md) | `assets/plugin/main.lua` 或 `assets/gesture/读出焦点.lua` |
| 普通/普通语音指令 | [专用指令](references/commands.md)、[点击流程](references/api/click-flow.md) | `assets/command/教程问候` |
| 手势绑定/整套方案 | [手势](references/gestures.md)、[用户手势教程](references/guides/手势.md) | `assets/gesture/读出焦点.lua`（不是 gpk） |
| 独立工具 | [工具](references/tools.md)、[Activity](references/api/activity.md)、[布局及控件](references/api/layout.md)、[存储](references/api/storage.md) | `assets/tool/main.lua` |
| 超级语音 | [超级语音](references/voice.md)、[Lua 扩展](references/api/lua-extensions.md)、[动作与反馈](references/api/actions.md) | `assets/voice/main.lua` |
| 网络/JSON | [HTTP 和 JSON](references/api/http.md)、[异步](references/api/async.md) | `examples/http-preview/main.lua` |
| OCR/截图 | [识别与截图](references/api/ocr.md) | `examples/ocr-preview/main.lua` |
| 文件与数据 | [存储](references/api/storage.md)、[Lua 扩展](references/api/lua-extensions.md) | `examples/preferences-tool/main.lua` |
| 点击引擎进阶 | [完整点击手册](references/click/README.md) 及相关分篇 | `examples/click-functions/main.lua`、`examples/click-branch/main.lua` |
| AndroLua 内置类 / 界面 | [AndroLua](references/androlua/README.md)、[桥接细节](references/api/bridge-details.md) 与目标类索引 | `examples/expandable-tool/main.lua`、`examples/editor-tool/main.lua` 等 |
| 查接口/类/重载 | [API 导航](references/api/README.md)、`api-index.json`、[声明索引](references/index/README.md) | `scripts/lookup.py` |
| 检查/打包 | [打包](references/packaging.md)、[测试与排错](references/testing.md) | `scripts/project.py`、`tests/` |

用户操作说明见 [用户教程目录](references/guides/README.md)。如用户教程和本版开发接口说明存在细节差异，以本版接口说明为开发基线，但实际版本仍需设备验证。

## 必须记住的边界
- `main.lua` 是插件、工具、超级语音项目入口。PPK、XPK、VPK 的 ZIP 根直接含入口，不得再套一层项目名。普通指令 UTF-8 文本，名称通常不带扩展名。手势功能是方案内 Lua 脚本；整套 GPK 依赖真实导出样例。
- `node` 是调用时传入的焦点（可能 nil）；`service.getFocusView()` 可能退回根节点，不能当作真正获得目标控件的证明。换页后重新查找。
- `service.click` 有多种重载，最外层表是候选、内层表是顺序步骤；立即返回 true 不代表全流程成功。回调的 `idx` 不是统一的 1 起始索引。
- 超级语音使用全局 `cmd`，不是第二个位置参数。命中返回布尔 true，无关 false；正常语音指令按名字匹配。手势脚本回退行为因模式、方案和绑定而异。
- 工具有 `activity`、`this`、可能可用的 `service`；进入工具后原应用焦点不一定存在。独立工具布局使用 Android View 或 loadlayout，非网页前端。
- 当前开发资料基于本次提供的源码快照与原教程；应用版本号未确定。已验证范围见 [测试说明](references/testing.md)。不发布原始源码或内部实现全文。
