# LuaTable — 公开声明索引

Java 全名：`com.luajava.LuaTable`。类型：class。本类直接声明 **16** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

继承：`LuaObject`。父类的公开方法未重复统计。

接口：`Map<K, V>`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `clear()` | `void` | 实例；仅声明 |
| `containsKey(Object key)` | `boolean` | 实例；仅声明 |
| `containsValue(Object value)` | `boolean` | 实例；仅声明 |
| `entrySet()` | `Set<Entry<K, V>>` | 实例；仅声明 |
| `get(Object key)` | `V` | 实例；[关联参考](../api/luajava.md) |
| `isEmpty()` | `boolean` | 实例；仅声明 |
| `keySet()` | `Set<K>` | 实例；仅声明 |
| `put(K key, V value)` | `V` | 实例；[关联参考](../api/luajava.md) |
| `putAll(Map p1)` | `void` | 实例；仅声明 |
| `remove(Object key)` | `V` | 实例；仅声明 |
| `isList()` | `boolean` | 实例；仅声明 |
| `length()` | `int` | 实例；仅声明 |
| `size()` | `int` | 实例；[关联参考](../api/luajava.md) |
| `values()` | `Collection<V>` | 实例；仅声明 |
| `LuaTable(LuaState L)` | `—` | 构造；仅声明 |
| `insert(int idx, Object table)` | `void` | 实例；仅声明 |
