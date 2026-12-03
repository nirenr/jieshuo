# LuaFunction — 公开声明索引

Java 全名：`com.luajava.LuaFunction`。类型：class。本类直接声明 **4** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

继承：`LuaObject`。父类的公开方法未重复统计。

接口：`LuaMetaTable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `__call(Object[] arg)` | `T` | 实例；仅声明 |
| `__index(String key)` | `Object` | 实例；仅声明 |
| `__newIndex(String key, Object value)` | `void` | 实例；仅声明 |
| `call(Object... args)` | `T` | 实例；仅声明 |
