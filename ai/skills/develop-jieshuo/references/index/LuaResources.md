# LuaResources — 公开声明索引

Java 全名：`com.androlua.LuaResources`。类型：class。本类直接声明 **29** 条方法/构造，公开字段 **2** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Resources`。父类的公开方法未重复统计。

接口：`LuaMetaTable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `isEnabled()` | `boolean` | 静态；仅声明 |
| `isEnabled(Context context)` | `boolean` | 静态；仅声明 |
| `setEnabled(Context context, boolean enabled)` | `void` | 静态；仅声明 |
| `load(Context context)` | `Map<String, String>` | 静态；仅声明 |
| `save(Context context, Map<String, String> data)` | `void` | 静态；仅声明 |
| `export(Context context, String lang)` | `String` | 静态；仅声明 |
| `export(HashMap<String, String> map, String lang)` | `String` | 静态；仅声明 |
| `export(Context context, HashMap<String, String> map, String lang)` | `String` | 静态；仅声明 |
| `export(String lang)` | `String` | 静态；仅声明 |
| `init(Context context, Resources superRes)` | `void` | 静态；仅声明 |
| `clear()` | `void` | 静态；仅声明 |
| `LuaResources(Resources superRes, AssetManager assets, DisplayMetrics metrics, Configuration config)` | `—` | 构造；仅声明 |
| `setText(int id, String text)` | `void` | 静态；[关联参考](../api/layout.md) |
| `setDrawable(int id, Drawable drawable)` | `void` | 静态；仅声明 |
| `setColor(int id, int color)` | `void` | 静态；仅声明 |
| `getResName(int id)` | `String` | 静态；仅声明 |
| `getText(int id)` | `CharSequence` | 实例；仅声明 |
| `getString(int id)` | `String` | 实例；仅声明 |
| `getString(int id, Object... formatArgs)` | `String` | 实例；仅声明 |
| `getText(int id, CharSequence def)` | `CharSequence` | 实例；仅声明 |
| `getStringArray(int id)` | `String[]` | 实例；仅声明 |
| `getDrawable(int id)` | `Drawable` | 实例；仅声明 |
| `getDrawable(int id, Theme theme)` | `Drawable` | 实例；仅声明 |
| `getColor(int id)` | `int` | 实例；仅声明 |
| `__call(Object... arg)` | `Object` | 实例；仅声明 |
| `put(String key, Object value)` | `int` | 静态；仅声明 |
| `get(String key)` | `Integer` | 静态；仅声明 |
| `__index(String key)` | `Object` | 实例；仅声明 |
| `__newIndex(String key, Object value)` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `stringIds` | `int[]` | final public static |
| `stringNames` | `String[]` | final public static |
