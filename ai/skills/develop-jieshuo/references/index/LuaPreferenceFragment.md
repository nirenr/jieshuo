# LuaPreferenceFragment — 公开声明索引

Java 全名：`com.androlua.LuaPreferenceFragment`。类型：class。本类直接声明 **6** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`PreferenceFragment`。父类的公开方法未重复统计。

接口：`Preference.OnPreferenceChangeListener, Preference.OnPreferenceClickListener`。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `onCreate(Bundle savedInstanceState)` | `void` | 实例；仅声明 |
| `setPreference(LuaTable<Integer, LuaTable> preferences)` | `void` | 实例；仅声明 |
| `setOnPreferenceChangeListener(Preference.OnPreferenceChangeListener listener)` | `void` | 实例；仅声明 |
| `setOnPreferenceClickListener(Preference.OnPreferenceClickListener listener)` | `void` | 实例；仅声明 |
| `onPreferenceChange(Preference preference, Object newValue)` | `boolean` | 实例；仅声明 |
| `onPreferenceClick(Preference preference)` | `boolean` | 实例；仅声明 |
