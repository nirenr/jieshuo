# LuaJavaAPI — 公开声明索引

Java 全名：`com.luajava.LuaJavaAPI`。类型：class。本类直接声明 **37** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `clearCaches()` | `void` | 静态；仅声明 |
| `objectIndex(long luaState, int idx, String searchName, int type)` | `int` | 静态；仅声明 |
| `callMethod(long luaState, int idx, String cacheName)` | `int` | 静态；仅声明 |
| `objectNewIndex(long luaState, int idx, String searchName, int type)` | `int` | 静态；仅声明 |
| `setFieldValue(LuaState L, Object obj, String fieldName)` | `int` | 静态；仅声明 |
| `setArrayValue(long luaState, int idx, int index)` | `int` | 静态；仅声明 |
| `setArrayValue(LuaState L, Object obj, int index)` | `int` | 静态；仅声明 |
| `getArrayValue(long luaState, int idx, int index)` | `int` | 静态；仅声明 |
| `asTable(long luaState, int idx)` | `int` | 静态；仅声明 |
| `newArray(long luaState, int idx, int size)` | `int` | 静态；仅声明 |
| `newArray(long luaState, int idx)` | `int` | 静态；仅声明 |
| `javaBindClass(long luaState, String className)` | `int` | 静态；仅声明 |
| `javaNewInstance(long luaState, String className)` | `int` | 静态；仅声明 |
| `javaNew(long luaState, int idx)` | `int` | 静态；仅声明 |
| `javaOverride(long luaState, int idx)` | `int` | 静态；仅声明 |
| `javaCreate(long luaState, int idx)` | `int` | 静态；仅声明 |
| `objectCall(long luaState, int idx)` | `int` | 静态；仅声明 |
| `createProxy(long luaState, String implem)` | `int` | 静态；仅声明 |
| `createArray(long luaState, String className)` | `int` | 静态；仅声明 |
| `javaLoadLib(long luaState, String className, String methodName)` | `int` | 静态；仅声明 |
| `javaToString(long luaState, int idx)` | `int` | 静态；仅声明 |
| `javaGc(long luaState, int idx)` | `void` | 静态；仅声明 |
| `javaClose(long luaState, int idx)` | `void` | 静态；仅声明 |
| `javaGetType(long luaState, int idx)` | `int` | 静态；仅声明 |
| `javaEquals(long luaState, int idx, int idx2)` | `int` | 静态；仅声明 |
| `javaInstanceof(long luaState, int idx, int idx2)` | `int` | 静态；仅声明 |
| `javaObjectLength(long luaState, int idx)` | `int` | 静态；仅声明 |
| `getContext(long luaState)` | `int` | 静态；仅声明 |
| `getMethod(Class<?> clazz, String methodName, boolean isClass)` | `ArrayList<Method>` | 静态；仅声明 |
| `checkField(LuaState L, Object obj, String fieldName)` | `int` | 静态；仅声明 |
| `checkMethod(LuaState L, Object obj, String methodName)` | `int` | 静态；仅声明 |
| `checkClass(LuaState L, Object obj, String className)` | `int` | 静态；仅声明 |
| `javaGetter(LuaState L, Object obj, String methodName)` | `int` | 静态；仅声明 |
| `javaSetter(LuaState L, Object obj, String methodName, Object value)` | `int` | 静态；仅声明 |
| `javaSetter(LuaState L, Object obj, String methodName)` | `int` | 静态；仅声明 |
| `pushJavaObject(int idx, Object obj)` | `void` | 静态；仅声明 |
| `getJavaObject2(int i)` | `Object` | 静态；仅声明 |
