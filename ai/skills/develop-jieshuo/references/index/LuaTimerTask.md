# LuaTimerTask — 公开声明索引

Java 全名：`com.androlua.LuaTimerTask`。类型：class。本类直接声明 **13** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`TimerTaskX`。父类的公开方法未重复统计。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaTimerTask(LuaContext luaContext, String src)` | `—` | 构造；仅声明 |
| `LuaTimerTask(LuaContext luaContext, String src, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaTimerTask(LuaContext luaContext, LuaObject func)` | `—` | 构造；仅声明 |
| `LuaTimerTask(LuaContext luaContext, LuaObject func, Object[] arg)` | `—` | 构造；仅声明 |
| `run()` | `void` | 实例；仅声明 |
| `cancel()` | `boolean` | 实例；[关联参考](../api/async.md) |
| `setArg(Object[] arg)` | `void` | 实例；仅声明 |
| `setArg(LuaObject arg)` | `void` | 实例；仅声明 |
| `setEnabled(boolean enabled)` | `void` | 实例；仅声明 |
| `isEnabled()` | `boolean` | 实例；仅声明 |
| `set(String key, Object value)` | `void` | 实例；仅声明 |
| `get(String key)` | `Object` | 实例；仅声明 |
| `doAsset(String name, Object... args)` | `void` | 实例；仅声明 |
