# LuaString — 公开声明索引

Java 全名：`com.luajava.LuaString`。类型：class。本类直接声明 **7** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

接口：`CharSequence`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaString(String string)` | `—` | 构造；仅声明 |
| `LuaString(byte[] string)` | `—` | 构造；仅声明 |
| `toByteArray()` | `byte[]` | 实例；仅声明 |
| `length()` | `int` | 实例；仅声明 |
| `charAt(int index)` | `char` | 实例；仅声明 |
| `subSequence(int start, int end)` | `CharSequence` | 实例；仅声明 |
| `toString()` | `String` | 实例；仅声明 |
