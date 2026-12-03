# LuaDialog — 公开声明索引

Java 全名：`com.androlua.LuaDialog`。类型：class。本类直接声明 **39** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`AlertDialog`。父类的公开方法未重复统计。

接口：`DialogInterface.OnClickListener`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaDialog(Context context)` | `—` | 构造；仅声明 |
| `LuaDialog(Context context, int theme)` | `—` | 构造；仅声明 |
| `getTitle()` | `String` | 实例；仅声明 |
| `setTitle(CharSequence title)` | `void` | 实例；仅声明 |
| `getMessage()` | `String` | 实例；仅声明 |
| `setMessage(CharSequence message)` | `void` | 实例；仅声明 |
| `setIcon(Drawable icon)` | `void` | 实例；仅声明 |
| `setButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setButton1(CharSequence text)` | `void` | 实例；仅声明 |
| `setButton2(CharSequence text)` | `void` | 实例；仅声明 |
| `setButton3(CharSequence text)` | `void` | 实例；仅声明 |
| `setPosButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setNegButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setNeuButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setOkButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setCancelButton(CharSequence text)` | `void` | 实例；仅声明 |
| `setOnClickListener(LuaDialog.OnClickListener listener)` | `void` | 实例；仅声明 |
| `setPositiveButton(CharSequence text, DialogInterface.OnClickListener listener)` | `void` | 实例；[关联参考](../api/layout.md) |
| `setNegativeButton(CharSequence text, DialogInterface.OnClickListener listener)` | `void` | 实例；[关联参考](../api/layout.md) |
| `setNeutralButton(CharSequence text, DialogInterface.OnClickListener listener)` | `void` | 实例；仅声明 |
| `onClick(DialogInterface dialog, int which)` | `void` | 实例；仅声明 |
| `getView()` | `View` | 实例；仅声明 |
| `setView(View view)` | `void` | 实例；仅声明 |
| `setItems(List<String> alist)` | `void` | 实例；仅声明 |
| `setItems(String[] items)` | `void` | 实例；仅声明 |
| `setAdapter(ListAdapter adp)` | `void` | 实例；仅声明 |
| `setSingleChoiceItems(CharSequence[] items)` | `void` | 实例；仅声明 |
| `setSingleChoiceItems(CharSequence[] items, int checkedItem)` | `void` | 实例；仅声明 |
| `setMultiChoiceItems(CharSequence[] items)` | `void` | 实例；仅声明 |
| `setMultiChoiceItems(CharSequence[] items, int[] checkedItems)` | `void` | 实例；仅声明 |
| `getListView()` | `ListView` | 实例；仅声明 |
| `setOnItemClickListener(final AdapterView.OnItemClickListener listener)` | `void` | 实例；仅声明 |
| `setOnItemLongClickListener(final AdapterView.OnItemLongClickListener listener)` | `void` | 实例；仅声明 |
| `setOnItemSelectedListener(final AdapterView.OnItemSelectedListener listener)` | `void` | 实例；仅声明 |
| `setOnCancelListener(DialogInterface.OnCancelListener listener)` | `void` | 实例；仅声明 |
| `setOnDismissListener(DialogInterface.OnDismissListener listener)` | `void` | 实例；仅声明 |
| `show()` | `void` | 实例；[关联参考](../api/layout.md) |
| `hide()` | `void` | 实例；仅声明 |
| `isShowing()` | `boolean` | 实例；仅声明 |
