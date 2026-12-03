# LuaContentObserver — 公开声明索引

Java 全名：`com.androlua.LuaContentObserver`。类型：class。本类直接声明 **5** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`ContentObserver`。父类的公开方法未重复统计。

接口：`LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaContentObserver(LuaContext context, String uri)` | `—` | 构造；仅声明 |
| `LuaContentObserver(LuaContext context, Uri mUri)` | `—` | 构造；仅声明 |
| `onChange(boolean selfChange, Uri uri)` | `void` | 实例；仅声明 |
| `setOnChangeListener(OnChangeListener listener)` | `void` | 实例；仅声明 |
| `gc()` | `void` | 实例；仅声明 |
