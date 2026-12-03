# LuaEditActivity — 公开声明索引

Java 全名：`com.androlua.LuaEditActivity`。类型：class。本类直接声明 **6** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`BaseActivity`。父类的公开方法未重复统计。

接口：`DialogInterface.OnClickListener, FileDialog.OnAddListener, EditDialog.EditDialogCallback`。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `extractText(InputStream var1)` | `String` | 实例；仅声明 |
| `onRequestPermissionsResult(int requestCode, String[] permissions, int[] grantResults)` | `void` | 实例；仅声明 |
| `onOptionsItemSelected(View item)` | `void` | 实例；仅声明 |
| `onClick(DialogInterface dialog, int which)` | `void` | 实例；仅声明 |
| `onAdd(String type, String text)` | `void` | 实例；仅声明 |
| `onCallback(String text)` | `void` | 实例；仅声明 |
