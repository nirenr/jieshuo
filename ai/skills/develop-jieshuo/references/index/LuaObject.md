# LuaObject — 公开声明索引

Java 全名：`com.luajava.LuaObject`。类型：class。本类直接声明 **35** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

接口：`Serializable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `getLuaState()` | `LuaState` | 实例；仅声明 |
| `push()` | `void` | 实例；仅声明 |
| `pop()` | `void` | 实例；仅声明 |
| `isNil()` | `boolean` | 实例；仅声明 |
| `isBoolean()` | `boolean` | 实例；仅声明 |
| `isNumber()` | `boolean` | 实例；仅声明 |
| `isInteger()` | `boolean` | 实例；仅声明 |
| `isString()` | `boolean` | 实例；仅声明 |
| `isFunction()` | `boolean` | 实例；仅声明 |
| `isJavaObject()` | `boolean` | 实例；仅声明 |
| `isJavaFunction()` | `boolean` | 实例；仅声明 |
| `isTable()` | `boolean` | 实例；仅声明 |
| `isUserdata()` | `boolean` | 实例；仅声明 |
| `type()` | `int` | 实例；仅声明 |
| `getBoolean()` | `boolean` | 实例；仅声明 |
| `getNumber()` | `double` | 实例；仅声明 |
| `getInteger()` | `long` | 实例；仅声明 |
| `getString()` | `String` | 实例；仅声明 |
| `getTable()` | `LuaTable<?, ?>` | 实例；仅声明 |
| `getFunction()` | `LuaFunction<?>` | 实例；仅声明 |
| `getObject()` | `Object` | 实例；仅声明 |
| `getField(String field)` | `LuaObject` | 实例；仅声明 |
| `setField(String field, Object obj)` | `void` | 实例；仅声明 |
| `getI(long idx)` | `LuaObject` | 实例；仅声明 |
| `setI(long idx, Object obj)` | `void` | 实例；仅声明 |
| `call_aux(Object[] args, int nres)` | `Object[]` | 实例；仅声明 |
| `call(Object... args)` | `Object` | 实例；仅声明 |
| `_call_aux(Object[] args, int nres)` | `LuaObject[]` | 实例；仅声明 |
| `_call(Object... args)` | `LuaObject` | 实例；仅声明 |
| `dump()` | `byte[]` | 实例；仅声明 |
| `asArray()` | `Object[]` | 实例；仅声明 |
| `asMap(LuaState L, Class<?> clazz, int idx)` | `Map` | 实例；仅声明 |
| `toString()` | `String` | 实例；仅声明 |
| `createProxy(String implem)` | `Object` | 实例；[关联参考](../api/luajava.md) |
| `createProxy(Class implem)` | `Object` | 实例；[关联参考](../api/luajava.md) |
