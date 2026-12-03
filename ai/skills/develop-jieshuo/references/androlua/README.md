# 解说内置 AndroLua 类参考（com.androlua）

本手册以本次提供的解说内置版本为准，不直接套用其他 AndroLua / AndroLua+ / FusionApp 版本。资料版本 JIESHUO-DEV-2.1.0，应用发行号未知，Android 真机尚未测试。

## 怎样使用这些类

先核对 [宿主](host.md) 和 [LuaJava](../api/luajava.md)；然后打开本次任务的分类行为说明以及目标类的独立声明索引。完整类名必须准确，避免 `ZipUtil` 等同名类冲突。`require "import"` 后可 `import "com.androlua.LuaEditor"`，或者 `local Editor=luajava.bindClass("com.androlua.LuaEditor")`。这只说明导入方式，不意味着每个类可以构造或每个方法都能正常调用。接口代理与继承见 [桥接细节](../api/bridge-details.md)。

| 手册 | 内容 |
|---|---|
| [宿主](host.md) | LuaActivity、LuaActivityX、LuaService、LuaApplication、LuaContext |
| [界面](ui.md) | LuaDialog、LuaEditor、列表适配器、Fragment、WebView |
| [图形](graphics.md) | LuaDrawable、LuaAnimation、位图、GIF、相机 |
| [异步](async.md) | LuaAsyncTask、线程、定时器、Ticker、观察者 |
| [网络](network.md) | Http、Download、LuaClient、LuaServer |
| [文件](files.md) | LuaUtil、两套 ZipUtil、文件与资源安全 |
| [内部类](internal.md) | 类加载、宿主内部入口、桥接辅助类、词法器等不推荐调用的原因 |
| [类目录](classes.md) | 全部 60 个顶层公开类型及公开成员类型的分类、声明与使用边界 |

## 证据等级

“行为说明”只覆盖正文明确解释的构造、方法、回调及限制；“公开声明索引”列本类直接公开成员及重载、公开字段、父类和接口（字段不发布初值）。后者用于查名和排错，并不代表所有成员可作为稳定 Lua API。不列隐式构造、继承成员、匿名类或非公开成员类型；查继承 API 要打开父类手册。不要直接实例化 Activity/Service/Application、内部 JNI 对象、访问账户/授权或替换运行环境。即使导入成功，仍需在授权的测试环境验证重载和实际行为。
