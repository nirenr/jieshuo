# LuaTimer — 公开声明索引

Java 全名：`com.androlua.LuaTimer`。类型：class。本类直接声明 **14** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`TimerX`。父类的公开方法未重复统计。

接口：`LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `gc()` | `void` | 实例；仅声明 |
| `LuaTimer(LuaContext main, String src)` | `—` | 构造；仅声明 |
| `LuaTimer(LuaContext main, String src, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaTimer(LuaContext main, LuaObject func)` | `—` | 构造；仅声明 |
| `LuaTimer(LuaContext main, LuaObject func, Object[] arg)` | `—` | 构造；仅声明 |
| `LuaTimer(TimerTaskX task)` | `—` | 构造；仅声明 |
| `start(long delay, long period)` | `void` | 实例；[关联参考](../api/async.md) |
| `start(long delay)` | `void` | 实例；[关联参考](../api/async.md) |
| `stop()` | `void` | 实例；[关联参考](../api/async.md) |
| `setEnabled(boolean enabled)` | `void` | 实例；仅声明 |
| `isEnabled()` | `boolean` | 实例；仅声明 |
| `getEnabled()` | `boolean` | 实例；仅声明 |
| `setPeriod(long period)` | `void` | 实例；仅声明 |
| `getPeriod()` | `long` | 实例；仅声明 |
