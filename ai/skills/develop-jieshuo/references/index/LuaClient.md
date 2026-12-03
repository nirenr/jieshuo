# LuaClient — 公开声明索引

Java 全名：`com.androlua.LuaClient`。类型：class。本类直接声明 **9** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/network.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

接口：`LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaClient(LuaContext context)` | `—` | 构造；仅声明 |
| `LuaClient()` | `—` | 构造；仅声明 |
| `start(String dstName, int dstPort)` | `boolean` | 实例；仅声明 |
| `stop()` | `boolean` | 实例；仅声明 |
| `setOnReadLineListener(OnReadLineListener listener)` | `void` | 实例；仅声明 |
| `gc()` | `void` | 实例；仅声明 |
| `write(String text)` | `boolean` | 实例；仅声明 |
| `flush()` | `boolean` | 实例；仅声明 |
| `newLine()` | `boolean` | 实例；仅声明 |
