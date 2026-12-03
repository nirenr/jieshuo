# LuaAsyncTask — 公开声明索引

Java 全名：`com.androlua.LuaAsyncTask`。类型：class。本类直接声明 **9** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`AsyncTaskX`。父类的公开方法未重复统计。

接口：`LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `gc()` | `void` | 实例；仅声明 |
| `LuaAsyncTask(LuaContext luaContext, long delay, LuaObject callback)` | `—` | 构造；仅声明 |
| `LuaAsyncTask(LuaContext luaContext, String src, LuaObject callback)` | `—` | 构造；仅声明 |
| `LuaAsyncTask(LuaContext luaContext, LuaObject func, LuaObject callback)` | `—` | 构造；仅声明 |
| `LuaAsyncTask(LuaContext luaContext, LuaObject func, LuaObject update, LuaObject callback)` | `—` | 构造；仅声明 |
| `execute()` | `void` | 实例；仅声明 |
| `update(Object msg)` | `void` | 实例；仅声明 |
| `update(String msg)` | `void` | 实例；仅声明 |
| `update(int msg)` | `void` | 实例；仅声明 |
