# 解说运行环境、项目入口和生命周期

适用基线：定制 Lua 5.3.3 + LuaJava 桥接；不是浏览器、Auto.js 或 Node.js。软件版本以设备为准。以下为静态行为核对，尚未 Android 真机验证。

## 五类运行环境

| 类型 | 入口 | 初始变量 | 返回/生命周期 |
|---|---|---|---|
| 插件 | 项目根 main.lua | service、this（服务对象）；node（调用时节点）；`...` 的首个参数亦为节点 | 返回任意 Lua 值经桥接转换；不要把 true 当作异步完成；项目目录对应的 LuaState 可能复用 |
| 手势功能 | 方案中的 Lua 文件 | service、this、node；位置参数可收到节点 | 布尔 true 表示已处理；false 可允许后续分支（非所有情景） |
| 超级语音 | 项目根 main.lua | service、this、node、cmd（识别文本）；`...` 仅收到节点 | 真布尔 true 消费口令；无关返回 false；可能因助手模式、授权或预置口令而不执行 |
| 扩展工具 | 项目根 main.lua；可选 init.lua | activity、this（Activity）；service（当前解说服务实例，可能 nil）；luajava.luadir、luajava.luapath | 独立页面；支持 onCreate/onStart/onResume/onPause/onStop/onDestroy 等生命周期 |
| 普通/普通语音指令 | 指令文本 | 通过指令引擎运行，不是用户 Lua 入口 | 普通语音指令按文件名匹配；详见 [指令](commands.md) |

工具创建后通常已切换窗口，不保证 `service.getFocusView()` 仍指向原应用。只有在服务连接有效时才调用服务方法。插件没有 activity，不能直接 `activity.setContentView`；使用服务对话框或独立工具。

## 全局及导入

服务与 Activity 均先打开 Lua 标准库、桥接库并注入宿主对象；`require "import"` 后可使用 `import`、`each`、`enum`、`dump`、`thread`、`task`、`timer`、`loadlayout`、`loadbitmap`、`loadmenu`、`getids`、`printstack`。这些辅助函数不是每个未导入的 LuaState 的默认全局。`print` 是宿主重定向的调试输出，不保证等价于指定的 TTS 朗读。用 `service.speak` 明确朗读。Activity 还提供 `set`、`call` 的线程桥接，详见异步参考。

| 名称 | 含义和限制 |
|---|---|
| `node` | 仅在有关节点的入口注入；工具不应假定存在；可能 nil 或失效 |
| `cmd` | 超级语音识别文本；使用 `local text=tostring(cmd or "")`，不可将其当代码执行 |
| `service` | 实际服务类型 `com.nirenr.talkman.TalkManAccessibilityService`，继承 `com.androlua.LuaService`；工具中可能 nil |
| `activity` | `com.androlua.LuaActivity`/其子类，工具中可用 |
| `this` | 对应当前宿主，后台任务中可能是任务对象，不应一律当 service |
| `luajava` | Java 类绑定、代理、数组转换等；见 [LuaJava](api/luajava.md) |
| `luajava.luadir` / `luajava.luapath` | Activity 初始注入的当前项目目录和入口路径；服务脚本初始化没有相同的保证 |
| `package.path` | 服务脚本的搜索路径包含项目所在目录、其 lua 子目录及 `?/init.lua`，再加宿主路径；Activity 也有其项目搜索路径。模块建议放项目目录，用 require 导入 |

## 缓存与错误

服务按脚本所在目录复用 LuaState。使用 `local` 避免残留的 cmd、node、模块变量或事件句柄。需要跨运行保存数据时使用明确的持久化机制，不依赖 Lua 全局变量永远保留。项目更新后如仍执行旧代码，先停止相关任务并使用解说的全部停止/缓存清理入口再测试。全部停止不保证取消任意第三方线程、HTTP 请求或用户自行安排的 Handler 任务。

`doFile` 等桥接方法的返回会经 LuaJava 转换，某些异常或授权分支可能返回 true 或 nil。不能通过 `if service.plugin(...) then` 断言插件已实际完成。需要执行成功结果时由受控项目约定回调或显式结果。服务方法是否存在、能否桥接、是否具备权限、是否已完成业务是不同的问题。

## 典型项目

- `assets/plugin/main.lua`：焦点文字反馈；可能在无焦点时退回窗口根节点。
- `assets/gesture/读出焦点.lua`：有文字时处理，无可读内容时 false。
- `assets/tool/main.lua`：独立计数器，使用 Android 控件。
- `assets/voice/main.lua`：复述口令，缺参和无关口令分别处理。
- `examples/`：多步点击回调、中文处理、列表读取、对话框、存储、网络和 OCR。

接口入口见 [API 导航](api/README.md)。
