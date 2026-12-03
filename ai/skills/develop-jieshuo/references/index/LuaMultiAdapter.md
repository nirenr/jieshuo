# LuaMultiAdapter — 公开声明索引

Java 全名：`com.androlua.LuaMultiAdapter`。类型：class。本类直接声明 **20** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`BaseAdapter`。父类的公开方法未重复统计。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaMultiAdapter(LuaContext context, LuaTable layout)` | `—` | 构造；仅声明 |
| `LuaMultiAdapter(LuaContext context, LuaTable<Integer, LuaTable<String, Object>> data, LuaTable<Integer, LuaTable> layout)` | `—` | 构造；仅声明 |
| `getViewTypeCount()` | `int` | 实例；仅声明 |
| `getItemViewType(int position)` | `int` | 实例；仅声明 |
| `setAnimation(LuaTable<Integer, LuaFunction<Animation>> animation)` | `void` | 实例；仅声明 |
| `setAnimationUtil(LuaTable<Integer, LuaFunction<Animation>> animation)` | `void` | 实例；仅声明 |
| `getCount()` | `int` | 实例；仅声明 |
| `getItem(int position)` | `Object` | 实例；仅声明 |
| `getItemId(int position)` | `long` | 实例；仅声明 |
| `getData()` | `LuaTable<Integer, LuaTable<String, Object>>` | 实例；仅声明 |
| `add(LuaTable<String, Object> item)` | `void` | 实例；仅声明 |
| `addAll(LuaTable<Integer, LuaTable<String, Object>> items)` | `void` | 实例；仅声明 |
| `insert(int position, LuaTable<String, Object> item)` | `void` | 实例；仅声明 |
| `remove(int position)` | `void` | 实例；仅声明 |
| `clear()` | `void` | 实例；仅声明 |
| `setNotifyOnChange(boolean notifyOnChange)` | `void` | 实例；仅声明 |
| `notifyDataSetChanged()` | `void` | 实例；仅声明 |
| `getDropDownView(int position, View convertView, ViewGroup parent)` | `View` | 实例；仅声明 |
| `setStyle(LuaTable<String, Object> theme)` | `void` | 实例；仅声明 |
| `getView(int position, View convertView, ViewGroup parent)` | `View` | 实例；仅声明 |
