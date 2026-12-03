# LuaApplication — 公开声明索引

Java 全名：`com.androlua.LuaApplication`。类型：class。本类直接声明 **98** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Application`。父类的公开方法未重复统计。

接口：`LuaContext`。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `getInstance()` | `LuaApplication` | 静态；仅声明 |
| `setAppList(ArrayList<String> list)` | `void` | 静态；仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, int flags)` | `Intent` | 实例；仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, @Nullable String broadcastPermission, @Nullable Handler scheduler)` | `Intent` | 实例；仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, @Nullable String broadcastPermission, @Nullable Handler scheduler, int flags)` | `Intent` | 实例；仅声明 |
| `getClassLoaders()` | `ArrayList<ClassLoader>` | 实例；仅声明 |
| `getLibrarys()` | `HashMap<String, String>` | 实例；仅声明 |
| `getId()` | `String` | 实例；仅声明 |
| `regGc(LuaGcable obj)` | `void` | 实例；仅声明 |
| `getLuaPath()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getDeLuaPath(String path)` | `String` | 实例；仅声明 |
| `getLuaPath(String path)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaPath(String dir, String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtPath(String path)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtPath(String dir, String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getWidth()` | `int` | 实例；仅声明 |
| `getHeight()` | `int` | 实例；仅声明 |
| `getLuaDir(String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaExtDir(String name)` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLibDir()` | `String` | 实例；仅声明 |
| `getOdexDir()` | `String` | 实例；仅声明 |
| `getUriForPath(String path)` | `Uri` | 实例；仅声明 |
| `getUriForFile(File path)` | `Uri` | 实例；仅声明 |
| `onCreate()` | `void` | 实例；仅声明 |
| `setDebug(boolean b)` | `void` | 实例；仅声明 |
| `getResources()` | `Resources` | 实例；仅声明 |
| `getFileName(String name, String ext)` | `String` | 静态；仅声明 |
| `clearAllActivity()` | `void` | 实例；仅声明 |
| `updateAllActivity()` | `void` | 实例；仅声明 |
| `inJieshuoActivity()` | `boolean` | 实例；仅声明 |
| `getSharedPreferences(String name, int mode)` | `SharedPreferences` | 实例；仅声明 |
| `getSystemService(@NonNull String name)` | `Object` | 实例；仅声明 |
| `init()` | `void` | 实例；仅声明 |
| `doAsset(String name, Object... args)` | `Object` | 实例；仅声明 |
| `readAsset(String name)` | `byte[]` | 实例；仅声明 |
| `getLuaDir()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getGesturesDir()` | `String` | 实例；仅声明 |
| `getCmdDir()` | `String` | 实例；仅声明 |
| `getGesturesDir(String name)` | `String` | 实例；仅声明 |
| `getGesturePath(String dir, String name)` | `String` | 实例；仅声明 |
| `getPluginsDir()` | `String` | 实例；仅声明 |
| `getPluginsDir(String name)` | `String` | 实例；仅声明 |
| `getPluginsPath(String dir, String name)` | `String` | 实例；仅声明 |
| `getHelpersDir()` | `String` | 实例；仅声明 |
| `getHelpersDir(String name)` | `String` | 实例；仅声明 |
| `getHelpersPath(String dir, String name)` | `String` | 实例；仅声明 |
| `getNotesDir()` | `String` | 实例；仅声明 |
| `getNotesPath(String name)` | `String` | 实例；仅声明 |
| `getSoundsDir()` | `String` | 实例；仅声明 |
| `getSoundsDir(String name)` | `String` | 实例；仅声明 |
| `getToolsDir()` | `String` | 实例；仅声明 |
| `getToolsDir(String name)` | `String` | 实例；仅声明 |
| `getResourcesDir(String name)` | `String` | 实例；仅声明 |
| `getResourcesDir()` | `String` | 实例；仅声明 |
| `getLabelsDir()` | `String` | 实例；仅声明 |
| `getLabelsDir(String name)` | `String` | 实例；仅声明 |
| `call(String name, Object[] args)` | `void` | 实例；仅声明 |
| `callStringFunction(String name, Object... args)` | `String` | 实例；仅声明 |
| `set(String name, Object object)` | `void` | 实例；仅声明 |
| `getGlobalData()` | `Map` | 实例；[关联参考](../api/storage.md) |
| `getSharedData(String key)` | `Object` | 实例；[关联参考](../api/storage.md) |
| `getSharedData(String key, Object def)` | `Object` | 实例；[关联参考](../api/storage.md) |
| `setSharedData(String key, Object value)` | `boolean` | 实例；[关联参考](../api/storage.md) |
| `get(String name)` | `Object` | 实例；仅声明 |
| `getLocalDir()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getMdDir()` | `String` | 实例；仅声明 |
| `getLuaExtDir()` | `String` | 实例；[关联参考](../api/storage.md) |
| `getLuaLpath()` | `String` | 实例；仅声明 |
| `getLuaCpath()` | `String` | 实例；仅声明 |
| `getContext()` | `Context` | 实例；仅声明 |
| `getLuaState()` | `LuaState` | 实例；仅声明 |
| `doFile(String path, Object[] arg)` | `Object` | 实例；仅声明 |
| `sendMsg(String msg)` | `void` | 实例；仅声明 |
| `sendError(String title, Exception msg)` | `void` | 实例；仅声明 |
| `checkInfo()` | `boolean` | 实例；仅声明 |
| `isVip()` | `boolean` | 实例；仅声明 |
| `setVip(boolean vip)` | `void` | 实例；仅声明 |
| `isAbc()` | `boolean` | 实例；仅声明 |
| `checkVip()` | `boolean` | 实例；仅声明 |
| `getTimerDir()` | `String` | 实例；仅声明 |
| `getTimerPath(String name)` | `String` | 实例；仅声明 |
| `getCmdPath(String s)` | `String` | 实例；仅声明 |
| `getDownloadDir()` | `String` | 实例；仅声明 |
| `getDownloadPath(String name)` | `String` | 实例；仅声明 |
| `getNaviDir()` | `String` | 实例；仅声明 |
| `getNaviPath(String s)` | `String` | 实例；仅声明 |
| `getHotKeysDir()` | `String` | 实例；仅声明 |
| `getHotKeysDir(String name)` | `String` | 实例；仅声明 |
| `getHotKeysPath(String dir, String name)` | `String` | 实例；仅声明 |
| `clearAndExit()` | `void` | 实例；仅声明 |
| `getAppList()` | `ArrayList<String>` | 静态；仅声明 |
| `getAllApp()` | `ArrayList<String>` | 实例；仅声明 |
| `getUserName(String s)` | `String` | 实例；仅声明 |
| `getUserId(String s)` | `String` | 实例；仅声明 |
| `getNamesDir()` | `String` | 实例；仅声明 |
| `getNamesPath(String path)` | `String` | 实例；仅声明 |
| `getBackupDir()` | `String` | 实例；仅声明 |
