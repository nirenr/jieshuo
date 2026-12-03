# LuaContext — 公开声明索引

Java 全名：`com.androlua.LuaContext`。类型：interface。本类直接声明 **26** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `getClassLoaders()` | `ArrayList<ClassLoader>` | 实例；仅声明 |
| `call(String func, Object... args)` | `void` | 实例；仅声明 |
| `set(String name, Object value)` | `void` | 实例；仅声明 |
| `getLuaPath()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaPath(String path)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaPath(String dir, String name)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaDir()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaDir(String dir)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaExtDir()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaExtDir(String dir)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaExtPath(String path)` | `String` | 实例；仅声明 |
| `getLuaExtPath(String dir, String name)` | `String` | 实例；仅声明 |
| `getLuaLpath()` | `String` | 实例；仅声明 |
| `getLuaCpath()` | `String` | 实例；仅声明 |
| `getContext()` | `Context` | 实例；仅声明 |
| `getLuaState()` | `LuaState` | 实例；仅声明 |
| `doFile(String path, Object... arg)` | `Object` | 实例；仅声明 |
| `sendMsg(String msg)` | `void` | 实例；仅声明 |
| `sendError(String title, Exception msg)` | `void` | 实例；仅声明 |
| `getWidth()` | `int` | 实例；[关联参考](../api/activity.md) |
| `getHeight()` | `int` | 实例；[关联参考](../api/activity.md) |
| `getGlobalData()` | `Map` | 实例；仅声明 |
| `getSharedData(String key)` | `Object` | 实例；[关联参考](../api/activity.md) |
| `getSharedData(String key, Object def)` | `Object` | 实例；[关联参考](../api/activity.md) |
| `setSharedData(String key, Object value)` | `boolean` | 实例；[关联参考](../api/activity.md) |
| `regGc(LuaGcable obj)` | `void` | 实例；仅声明 |
