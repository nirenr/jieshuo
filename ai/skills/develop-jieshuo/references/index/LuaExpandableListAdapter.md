# LuaExpandableListAdapter — 公开声明索引

Java 全名：`com.androlua.LuaExpandableListAdapter`。类型：class。本类直接声明 **22** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`BaseExpandableListAdapter`。父类的公开方法未重复统计。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaExpandableListAdapter(LuaContext context, LuaTable groupLayout, LuaTable childLayout)` | `—` | 构造；仅声明 |
| `LuaExpandableListAdapter(LuaContext context, LuaTable<Integer, LuaTable<String, Object>> groupData, LuaTable<Integer, LuaTable<Integer, LuaTable<String, Object>>> childData, LuaTable groupLayout, LuaTable childLayout)` | `—` | 构造；仅声明 |
| `setAnimationUtil(LuaFunction<Animation> animation)` | `void` | 实例；仅声明 |
| `getGroupCount()` | `int` | 实例；仅声明 |
| `getChildrenCount(int groupPosition)` | `int` | 实例；仅声明 |
| `getGroup(int groupPosition)` | `Object` | 实例；仅声明 |
| `getChild(int groupPosition, int childPosition)` | `Object` | 实例；仅声明 |
| `getGroupId(int groupPosition)` | `long` | 实例；仅声明 |
| `getChildId(int groupPosition, int childPosition)` | `long` | 实例；仅声明 |
| `hasStableIds()` | `boolean` | 实例；仅声明 |
| `getGroupItem(int groupPosition)` | `GroupItem` | 实例；仅声明 |
| `getGroupData()` | `LuaTable<Integer, LuaTable<String, Object>>` | 实例；仅声明 |
| `getChildData()` | `LuaTable<Integer, LuaTable<Integer, LuaTable<String, Object>>>` | 实例；仅声明 |
| `add(LuaTable<String, Object> groupItem)` | `GroupItem` | 实例；仅声明 |
| `add(LuaTable<String, Object> groupItem, LuaTable<Integer, LuaTable<String, Object>> childItem)` | `GroupItem` | 实例；仅声明 |
| `insert(int position, LuaTable<String, Object> groupItem, LuaTable<Integer, LuaTable<String, Object>> childItem)` | `GroupItem` | 实例；仅声明 |
| `remove(int idx)` | `void` | 实例；仅声明 |
| `clear()` | `void` | 实例；仅声明 |
| `setNotifyOnChange(boolean notifyOnChange)` | `void` | 实例；仅声明 |
| `getGroupView(int groupPosition, boolean isExpanded, View convertView, ViewGroup parent)` | `View` | 实例；仅声明 |
| `getChildView(int groupPosition, int childPosition, boolean isLastChild, View convertView, ViewGroup parent)` | `View` | 实例；仅声明 |
| `isChildSelectable(int groupPosition, int childPosition)` | `boolean` | 实例；仅声明 |
