# LuaEnhancer — 公开声明索引

Java 全名：`com.androlua.LuaEnhancer`。类型：class。本类直接声明 **5** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/internal.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaEnhancer(String cls)` | `—` | 构造；仅声明 |
| `LuaEnhancer(Class<?> cls)` | `—` | 构造；仅声明 |
| `setInterceptor(EnhancerInterface obj, MethodInterceptor interceptor)` | `void` | 实例；仅声明 |
| `create()` | `Class<?>` | 实例；仅声明 |
| `create(MethodFilter filer)` | `Class<?>` | 实例；仅声明 |
