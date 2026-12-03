# LuaService — 公开声明索引

Java 全名：`com.androlua.LuaService`。类型：class。本类直接声明 **95** 条方法/构造，公开字段 **2** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`AccessibilityService`。父类的公开方法未重复统计。

接口：`LuaContext`。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `getResources()` | `Resources` | 实例；仅声明 |
| `getService()` | `LuaService` | 静态；仅声明 |
| `getClassLoaders()` | `ArrayList<ClassLoader>` | 实例；仅声明 |
| `call(String func, Object... args)` | `void` | 实例；仅声明 |
| `set(String name, Object value)` | `void` | 实例；仅声明 |
| `loadDex(String path)` | `DexClassLoader` | 实例；仅声明 |
| `getLibrarys()` | `HashMap<String, String>` | 实例；仅声明 |
| `registerReceiver(LuaBroadcastReceiver receiver, IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `registerReceiver(LuaBroadcastReceiver.OnReceiveListerer ltr, IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `regGc(LuaGcable obj)` | `void` | 实例；仅声明 |
| `checkCmdPath(String path)` | `boolean` | 实例；仅声明 |
| `checkPluginPath(String path)` | `boolean` | 实例；仅声明 |
| `checkToolPath(String path)` | `boolean` | 实例；仅声明 |
| `getLuaPath()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaPath(String path)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaPath(String dir, String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtPath(String path)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtPath(String dir, String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaDir(String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtDir(String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaDir()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtDir()` | `String` | 实例；[关联参考](../api/storage.md) |
| `setLuaExtDir(String dir)` | `void` | 实例；仅声明 |
| `getLuaLpath()` | `String` | 实例；仅声明 |
| `getLuaCpath()` | `String` | 实例；仅声明 |
| `getContext()` | `Context` | 实例；仅声明 |
| `getLuaState()` | `LuaState` | 实例；仅声明 |
| `getUriForPath(String path)` | `Uri` | 实例；[关联参考](../api/activity.md) |
| `getUriForFile(File path)` | `Uri` | 实例；[关联参考](../api/activity.md) |
| `onAccessibilityEvent(AccessibilityEvent event)` | `void` | 实例；仅声明 |
| `onInterrupt()` | `void` | 实例；仅声明 |
| `onCreate()` | `void` | 实例；仅声明 |
| `callPhone(String no)` | `void` | 实例；仅声明 |
| `createDialog()` | `LuaDialog` | 实例；[关联参考](../api/layout.md) |
| `createDialog(String title, String msg)` | `LuaDialog` | 实例；[关联参考](../api/layout.md) |
| `createDialog(String title, String[] items)` | `LuaDialog` | 实例；[关联参考](../api/layout.md) |
| `createDialog(String title, List<String> items)` | `LuaDialog` | 实例；[关联参考](../api/layout.md) |
| `onDestroy()` | `void` | 实例；[关联参考](../api/async.md) |
| `newTask(LuaObject func)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `newTask(LuaObject func, LuaObject callback)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `newTask(LuaObject func, LuaObject update, LuaObject callback)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `newThread(LuaObject func)` | `LuaThread` | 实例；仅声明 |
| `newThread(LuaObject func, Object[] arg)` | `LuaThread` | 实例；仅声明 |
| `newTimer(LuaObject func)` | `LuaTimer` | 实例；仅声明 |
| `newTimer(LuaObject func, Object[] arg)` | `LuaTimer` | 实例；仅声明 |
| `task(long delay, LuaObject func)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `task(LuaObject func)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `task(LuaObject func, LuaObject callback)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `task(LuaObject func, LuaObject update, LuaObject callback)` | `LuaAsyncTask` | 实例；[关联参考](../api/async.md) |
| `thread(LuaObject func)` | `LuaThread` | 实例；[关联参考](../api/async.md) |
| `thread(LuaObject func, Object[] arg)` | `LuaThread` | 实例；[关联参考](../api/async.md) |
| `timer(LuaObject func, long period)` | `LuaTimer` | 实例；[关联参考](../api/async.md) |
| `timer(LuaObject func, long period, Object[] arg)` | `LuaTimer` | 实例；[关联参考](../api/async.md) |
| `timer(LuaObject func, long delay, long period)` | `LuaTimer` | 实例；[关联参考](../api/async.md) |
| `timer(LuaObject func, long delay, long period, Object[] arg)` | `LuaTimer` | 实例；[关联参考](../api/async.md) |
| `ticker(final LuaObject func, long period)` | `Ticker` | 实例；[关联参考](../api/async.md) |
| `openActivity(String path, AccessibilityNodeInfo arg)` | `void` | 实例；仅声明 |
| `openActivity(String path, Parcelable[] arg)` | `void` | 实例；仅声明 |
| `openActivity(String path, Serializable[] arg)` | `void` | 实例；仅声明 |
| `startActivity(Intent intent)` | `void` | 实例；仅声明 |
| `reSize()` | `void` | 实例；仅声明 |
| `getDensity()` | `int` | 实例；仅声明 |
| `getWidth()` | `int` | 实例；[关联参考](../api/service.md) |
| `getHeight()` | `int` | 实例；[关联参考](../api/service.md) |
| `getDisplayWidth()` | `int` | 实例；[关联参考](../api/service.md) |
| `getDisplayHeight()` | `int` | 实例；[关联参考](../api/service.md) |
| `getGlobalData()` | `Map` | 实例；[关联参考](../api/storage.md) |
| `getSharedData(String key)` | `Object` | 实例；[关联参考](../api/storage.md) |
| `getSharedData(String key, Object def)` | `Object` | 实例；[关联参考](../api/storage.md) |
| `setSharedData(String key, Object value)` | `boolean` | 实例；[关联参考](../api/storage.md) |
| `clearLuaCache()` | `void` | 实例；仅声明 |
| `doFile(String filePath)` | `Object` | 实例；仅声明 |
| `doFile(String filePath, AccessibilityNodeInfo node)` | `Object` | 实例；仅声明 |
| `requestPermissions(String[] permission)` | `void` | 实例；仅声明 |
| `doFile(String filePath, AccessibilityNodeInfo node, String arg)` | `Object` | 实例；仅声明 |
| `doFile(String filePath, Object... args)` | `Object` | 实例；仅声明 |
| `doString(String src, Object... args)` | `Object` | 实例；仅声明 |
| `doString(LuaState L, String src, Object... args)` | `Object` | 实例；仅声明 |
| `doAsset(String name, Object... args)` | `Object` | 实例；仅声明 |
| `readAsset(String name)` | `byte[]` | 实例；仅声明 |
| `newActivity(String path, boolean newDocument)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path, Object[] arg, boolean newDocument)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, boolean newDocument)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, Object[] arg, boolean newDocument)` | `void` | 实例；[关联参考](../api/activity.md) |
| `sendMsg(String msg)` | `void` | 实例；[关联参考](../api/actions.md) |
| `sendError(String title, Exception msg)` | `void` | 实例；仅声明 |
| `showToast(String text)` | `void` | 静态；[关联参考](../api/actions.md) |
| `createShortcut(String text, String name)` | `void` | 实例；仅声明 |
| `createShortcut(String text, String name, String icon)` | `void` | 实例；仅声明 |
| `shareFile(String path)` | `void` | 实例；仅声明 |
| `installApk(String path)` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `luaDir` | `String` | public |
| `luaCpath` | `String` | public |
