# LuaBitmapDrawable — 公开声明索引

Java 全名：`com.androlua.LuaBitmapDrawable`。类型：class。本类直接声明 **16** 条方法/构造，公开字段 **8** 条。

分类参考：[使用说明](../androlua/graphics.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Drawable`。父类的公开方法未重复统计。

接口：`Runnable, LuaGcable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `setCacheTime(long time)` | `void` | 静态；仅声明 |
| `getCacheTime()` | `long` | 静态；仅声明 |
| `LuaBitmapDrawable(LuaContext context, String path, Drawable def)` | `—` | 构造；仅声明 |
| `LuaBitmapDrawable(LuaContext context, String path)` | `—` | 构造；仅声明 |
| `getIntrinsicWidth()` | `int` | 实例；仅声明 |
| `getIntrinsicHeight()` | `int` | 实例；仅声明 |
| `draw(Canvas canvas)` | `void` | 实例；仅声明 |
| `setScaleType(int scaleType)` | `void` | 实例；仅声明 |
| `setFillColor(int fillColor)` | `void` | 实例；仅声明 |
| `setAlpha(int alpha)` | `void` | 实例；仅声明 |
| `setColorFilter(ColorFilter colorFilter)` | `void` | 实例；仅声明 |
| `getOpacity()` | `int` | 实例；仅声明 |
| `getHttpBitmap(LuaContext context, String url)` | `String` | 静态；仅声明 |
| `run()` | `void` | 实例；仅声明 |
| `gc()` | `void` | 实例；仅声明 |
| `isGc()` | `boolean` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `MATRIX` | `int` | final public static |
| `FIT_XY` | `int` | final public static |
| `FIT_START` | `int` | final public static |
| `FIT_CENTER` | `int` | final public static |
| `FIT_END` | `int` | final public static |
| `CENTER` | `int` | final public static |
| `CENTER_CROP` | `int` | final public static |
| `CENTER_INSIDE` | `int` | final public static |
