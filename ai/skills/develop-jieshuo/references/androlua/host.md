# 宿主、上下文和生命周期

`com.nirenr.talkman.TalkManAccessibilityService` 继承 `com.androlua.LuaService`，后者继承 Android AccessibilityService。`service` 在插件/手势/超级语音中指解说实际服务实例；不能 `LuaService()` 或自行启动一个普通 Service 来替代读屏服务。`LuaActivityX` 是 `LuaActivity` 的空派生类，本快照没有额外公开方法；不要凭 X 后缀推断 AndroidX 接口。`Main`、`LuaEditActivity`、`LuaWallpaperService`、`LuaWallpaperSetting` 是宿主入口/组件，默认不作为第三方项目直接构造。

## 业务应使用的已有对象

| 对象/类 | 用法与边界 |
|---|---|
| LuaActivity / LuaActivityX | 扩展工具使用已注入的 `activity`，用 Android View、`loadlayout` 构建 UI。入口、页面跳转、结果、生命周期详见 [Activity](../api/activity.md)。继承类的方法通过已有实例调用 |
| LuaService / TalkManAccessibilityService | 插件用 `service`，包括继承的任务、文件路径及上下文接口与解说自身的焦点/朗读/指令。不能假定工具的 service 总可用 |
| LuaContext | Java 接口，给需要宿主 LuaState/Context/路径/错误报告的类传现有 `activity` 或 `service`（满足其运行条件）。不是可 new 的 Context |
| LuaApplication | 进程级应用宿主。不要 new、改变授权、应用全局缓存或其他项目的共享设置；使用项目范围的数据键，优先现有宿主提供的读写 API |
| LuaGcable | 清理接口，宿主会登记某些任务/对象的 gc；项目仍负责及时停止自己的资源 |
| LuaResources | 资源包装层，构造及资源 ID 操作有宿主依赖。常规界面优先使用 `activity.getResources()`；不得假定可修改解说自身资源 |

```lua
-- XPK：Activity 工具入口；不是插件模板。
require "import"
import "android.widget.TextView"
local v=TextView(activity)
v.setText("本工具使用宿主 Activity")
activity.setContentView(v)
```

涉及读屏服务和 Activity 时应独立判断：例如工具需要读屏能力，先判断 service 再使用；插件需要对话框不假定有 activity，按服务窗口权限处理。`this`、`activity`、`service` 的实际含义见 [运行环境](../runtime.md)。退出不关闭解说进程，不调用宿主 onCreate/onDestroy 来模拟生命周期。为每个项目使用独立存储键、文件夹和回调状态；有关异步任务见 [async](async.md)。
