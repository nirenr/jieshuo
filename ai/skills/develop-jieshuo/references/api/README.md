# API 导航与证据等级

本手册由本次源码快照静态核对及原有教程整理而成，不公开软件原始实现。应用发行版本未确定；Lua 内核标识为 5.3.3（定制）。所有接口均未 Android 真机测试。

## 查阅顺序

| 文档 | 内容 |
|---|---|
| [service.md](service.md) | 解说服务、焦点、文本、状态、导航、应用 |
| [node.md](node.md) | 节点与选择器、Java List、Android API 与解说辅助方法 |
| [actions.md](actions.md) | 点击、滑动、输入、剪贴板、语音反馈、功能调用 |
| [click-flow.md](click-flow.md) | 自动点击表速查（原地址） |
| [点击引擎完整参考](../click/README.md) | 表结构、条件、调度、函数、坐标、回调、循环及停止 |
| [AndroLua 全类参考](../androlua/README.md) | com.androlua、util 的完整类目录与分类行为 |
| [bridge-details.md](bridge-details.md) | com.luajava 桥接、回调、内部类边界 |
| [activity.md](activity.md) | 工具宿主、页面、生命周期、对话框 |
| [layout.md](layout.md) | Android 控件、loadlayout、列表、菜单、可访问性 |
| [luajava.md](luajava.md) | 桥接、类型、数组、接口代理、重载 |
| [lua-extensions.md](lua-extensions.md) | Lua 5.3 定制库，UTF-8、table、io、import |
| [async.md](async.md) | task、thread、timer、ticker、Handler、取消 |
| [http.md](http.md) | Http、请求头、回调、JSON |
| [storage.md](storage.md) | 文件、路径、共享数据、私有数据 |
| [ocr.md](ocr.md) | OCR、截图及其回调 |
| [builtins.md](builtins.md) | 内置功能名、动作参数与语言匹配 |
| [接口声明索引](../index/README.md) | 所选类的公开声明、重载及查询边界 |

## 使用证据而不是猜测

- **行为核对**：手册说明覆盖该用法，含参数、返回值、关键条件和已知限制；不是设备测试承诺。
- **关联参考**：某方法家族有相关手册，但某一重载可能仅有声明；必须看正文，不从方法家族直接推广。
- **仅声明**：通过 Java 语法树提取的公开声明，存在不等于稳定插件接口。可能属于设置、系统生命周期、内部对象、兼容层；不直接用于生成代码，直到取得目标版本可靠说明。
- **Android 平台**：如 AccessibilityNodeInfo、View、Intent 的标准 API；本包不复制完整 Android SDK，版本要求应查目标系统/API 文档；不要把平台 API 名称假称为解说扩展。
- **模拟/语法**：只针对提供的 Lua 示例，详见测试记录。任何 Java 桥接、权限、Android 交互和安装行为仍需真机检查。

`api-index.json` 是按类组织的机器可读导航（含全部上述两包的公开顶层与公开嵌套类型、字段及继承关系；字段与方法分计），包含候选方法名、重载数、详细 JSON/Markdown 路径。详细条目在 `references/index/` 下按类存放；可运行 `python scripts/lookup.py getFocusView`、`python scripts/lookup.py Http.post` 或 `python scripts/lookup.py --json click` 查询。不要让 AI 直接把全部声明索引灌入上下文。
