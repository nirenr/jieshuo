# 检查与排错：验证范围

## 基线与证据

资料版本 JIESHUO-DEV-2.1.0。来自用户提供的源码快照与原 README/用户教程；未确定具体应用发行版本。Lua 内核为定制 Lua 5.3.3。手册只发布接口说明、签名与原创示例，不分发原始软件实现、编译器、密钥或应用数据。

| 检查 | 本版结果 |
|---|---|
| Java 声明索引 | JDK 语法树重新解析 com.androlua 及 util 的 60 个公开顶层类型和 21 个公开成员类型，com.luajava 16+1 个公开类型；保留其他原索引，合计 118 类型、2547 条直接公开方法/构造、170 字段。解析无错误；不等同可用 API |
| 内置动作名 | 202 条资源标签映射；按本机语言/模式核对，未逐项执行 |
| 定制 Lua 解析器 | 使用附件定制 Lua 内核构建 Linux 语法检查程序（不含 Android/JNI 桥接）；本次 23 个 Lua 文件全部通过解析，原转换脚本亦通过 |
| Lua 扩展断言 | `tests/native_extensions.lua` 在上述内核运行通过：UTF-8、表操作、临时文件、continue、switch、lambda、逻辑符号、省略 then |
| 模拟分支 | `tests/mock_examples.lua` 通过：插件空焦点/正常文字、严格焦点、手势回退、超级语音命中/无关/缺参、页面文字、HTTP/OCR 默认保护条件 |
| 点击执行器控制流 | 本次在隔离的 Java 桩环境运行原 ClickRunnable 执行逻辑，20 项检查通过。桩替代 Android 节点、LuaState/LuaTable、Handler、查找及手势；只验证候选/步骤/分支/回调/计数/取消，未验证真实选择器、LuaJava、JSON 手势或手机 |
| Python 检查与打包 | 本次 `tests/check_click_test.py` 通过；10 个 PPK/XPK/VPK 模板/新增项目检查与打包通过；静态结构检查不执行作品 |
| Android 真机 | 未测试；未验证具体版本 LuaJava 重载、UI、权限、安装、OCR、网络或真实点击/朗读 |

此前关于普通指令转换脚本“缺少 then 造成语法错误”的判断不准确：同源定制内核能够解析省略 then 的写法，基线转换脚本也通过加载检查。不能根据标准 Lua 解析器推断解说指令引擎故障。

## 本地检查

在技能根运行 `python scripts/project.py check plugin assets/plugin` 或 `python scripts/lookup.py Http.get`。若有可信的解说同源解释器，可在用户授权下运行 tests/ 中的纯 Lua 断言；不要求在手机运行测试脚本。不要在生产项目中 `dofile` 任意测试或未知文件。标准解释器不支持 native_extensions.lua 的定制语法。

## 手机测试顺序

1. 保留原项目、记录软件版本及 Android 版本。先安装最小模板，核对真实入口。
2. 测试成功、空值、无权限、控件未找到及用户取消。手势和语音另测无关场景，不能吞掉其他命令。
3. 涉及查找与点击时，先仅定位（不点击）；检查实际目标后再启用动作。重试和超时有限；不要用重复点击弥补未知失败。
4. 网络、OCR、文件操作默认保护条件；明确授权，核对 TLS/识别设置/路径，不使用真实敏感内容做首次测试。
5. 记录完整报错、发生步骤、预期结果和实际结果；一次修复一个问题，保留原有功能。

| 现象 | 排查 |
|---|---|
| AI 生成 JS 或 Auto.js | 实际读取 SKILL.md、目标 API、模板；严格 Lua/专用指令入口。仅 URL 不是加载证明 |
| nil service/activity | 检查运行入口和服务连接；工具不可假定 service 存在，插件不可假定 activity |
| 找到节点但操作失败 | 节点已失效、不可见、被覆盖、目标错误或权限受限；重新查找和核对 |
| Java no matching method | 查询声明和行为手册，重载/数组/Map/接口代理类型与实际版本不匹配 |
| 中文截取乱码 | Lua 字节、UTF-8 码点、Java UTF-16 索引混用 |
| 指令结束却无实际结果 | 调度回调不是目标业务完成；检查后续页面与真实控件文字 |
| 普通 luac 报 then/continue | 定制语法；优先可移植写法或同源解析器检查，不能直接断定本机引擎坏了 |
| 旧代码仍执行 | LuaState/模块缓存、重复安装、绑定错误；先确认项目、停止自己的任务、按宿主方式刷新 |
| HTTP/OCR 无回调 | 服务/权限/引擎/TLS/取消等条件，有限超时；不绕过授权，不无限重试 |
| 导入失败 | PPK/XPK/VPK ZIP 根必须含 main.lua；GPK 依实际导出模板，不是任意 Lua 项目 |

没有设备运行证据时只说“已生成/语法通过/模拟通过”。

## 本次点击执行逻辑模拟项目

- outer-first
- outer-second
- sequence-start-not-done
- sequence-done
- fallback-first-unavailable
- retry-start
- retry-no-fallback
- optional-retry
- repeat-success
- combined-first-miss
- later-nested-failure-continues
- first-nested-continuation
- later-empty-table-no-callback
- empty-outer-no-callback
- later-direct-nil-continues
- later-direct-true-is-selector
- first-function-not-dispatched
- named-true-index-and-focus
- function-exception-no-callback
- cancel-observed-next-step

上述英文标识是隔离测试用例名称。没有将原 Java 实现或 Android 桩测试工程放进发布包。`tests/check_click_test.py` 是可复现的纯 Python 检查；设备验证仍由用户完成。
