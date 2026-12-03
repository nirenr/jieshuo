# LuaRunnable — 公开声明索引

Java 全名：`com.androlua.LuaRunnable`。类型：class。本类直接声明 **21** 条方法/构造，公开字段 **1** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Thread`。父类的公开方法未重复统计。

接口：`Runnable, LuaMetaTable, LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `gc()` | `void` | 实例；仅声明 |
| `__call(Object[] arg)` | `Object` | 实例；仅声明 |
| `__index(final String key)` | `Object` | 实例；仅声明 |
| `__newIndex(String key, Object value)` | `void` | 实例；仅声明 |
| `LuaRunnable(LuaContext luaContext, String src)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, String src, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, String src, boolean isLoop)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, String src, boolean isLoop, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, LuaObject func)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, LuaObject func, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, LuaObject func, boolean isLoop)` | `—` | 构造；仅声明 |
| `LuaRunnable(LuaContext luaContext, LuaObject func, boolean isLoop, Object[] arg)` | `—` | 构造；仅声明 |
| `run()` | `void` | 实例；仅声明 |
| `call(String func)` | `void` | 实例；仅声明 |
| `call(String func, Object[] args)` | `void` | 实例；仅声明 |
| `set(String key, Object value)` | `void` | 实例；仅声明 |
| `get(String key)` | `Object` | 实例；仅声明 |
| `quit()` | `void` | 实例；仅声明 |
| `push(int what, String s)` | `void` | 实例；仅声明 |
| `push(int what, String s, Object[] args)` | `void` | 实例；仅声明 |
| `doAsset(String name, Object... args)` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `isRun` | `boolean` | public |
