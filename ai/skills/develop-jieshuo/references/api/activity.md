# Activity 独立工具运行环境

适用：解说扩展工具（XPK）。`activity` 是 LuaActivity（可能为派生类），`this` 为当前宿主；`service` 可能为 nil，或没有可用读屏服务。不要在插件中假定有 activity。工具进入后原应用的可访问焦点可能已经变化。

## 常用方法（行为核对）

| 调用 | 参数、效果和限制 |
|---|---|
| `activity.setTitle(title)` | 设置工具页面标题（Android 继承方法）；String/CharSequence |
| `activity.setContentView(view)` | Android View 作为整个页面内容 |
| `activity.setContentView(layout)` | Lua 布局表或布局名称；也支持第二个 Lua 环境对象；复杂页面建议显式 loadlayout |
| `activity.getListView()` | 返回宿主列表控件；自建布局的列表要使用自己的引用 |
| `activity.setItems(String[])` / `setAdapter(adapter)` | 宿主默认列表用法，不用于任意自建列表 |
| `activity.getWidth()` / `getHeight()` | 界面尺寸；受布局、系统状态影响，不能保证某控件已布局 |
| `activity.getDecorView()` | 获取装饰 View；不等同可访问性根节点 |
| `activity.getLuaDir()` / `getLuaPath()` | 项目目录/入口路径；有相对路径参数重载（见声明索引） |
| `activity.getLocalDir()` / `getLuaExtDir()` | 私有/外部目录入口；不能假定外部存储可写 |
| `activity.getSharedData(key[,default])` / `setSharedData(key,value)` | 共享持久化值，类型见 [存储](storage.md) |
| `activity.newActivity(path[,args])` | 打开本地 Lua Activity；args 是 Java Object[]（通过 Lua 表转换须设备验证）；也有 requestCode、动画参数重载 |
| `activity.result(data)` | 将 Object[] 结果返回上一页面；需配合实际调用约定 |
| `activity.finish()` | 退出当前工具，行为由宿主控制；避免直接结束解说进程 |
| `activity.task/thread/timer/ticker(...)` | 见 [异步](async.md) |
| `activity.getUriForFile(file)` / `getUriForPath(path)` | 为合法文件取得 URI；分享时处理授权，不能随意公开用户文件 |

## 生命周期

`onCreate`/`onStart`/`onResume`/`onPause`/`onStop`/`onDestroy` 为宿主向 Lua 分发的生命周期回调；入口执行和 onCreate 时机依宿主。界面尽量在 main.lua 顶层创建，不要又在 onCreate 重复构建。`onKeyDown(keyCode,event)` 等有回调返回值约定；仅明确消费时返回 true，避免截获系统返回键。`onActivityResult`/`onResult` 的参数以实际宿主签名为准，不假设等同普通 Activity。退出清理自己的计时器、异步请求和监听，不关闭全局服务或清除其他插件资源。

可选 `init.lua` 用于 `appname`、`debugmode`、`theme` 等初始化配置（独立环境，不是 main.lua 的变量注入机制）；最小项目只需 main.lua。使用标准 Android View 及事件，详见 [布局](layout.md)。没有明确资料时不编造 `activity.show()`、`activity.toast()` 等方法；可用 Android `Toast.makeText(activity, text, Toast.LENGTH_SHORT).show()`。

## 最小页面

```lua
require "import"
import "android.widget.TextView"
activity.setTitle("练习")
local view = TextView(activity)
view.setText("解说扩展工具")
activity.setContentView(view)
```

真实设备验证：首次打开、返回、再次打开、横竖屏、读屏焦点、按钮激活、无 service 时的反馈。不要把运行时声明索引中的内部生命周期方法当成插件必须直接调用的 API。

补充：`LuaActivityX` 是本基线 `LuaActivity` 的空派生类；不应自行构造宿主。完整 [AndroLua 宿主](../androlua/host.md) 与 [界面](../androlua/ui.md) 可按需阅读。
