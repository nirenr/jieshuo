# LuaWallpaperService — 公开声明索引

Java 全名：`com.androlua.LuaWallpaperService`。类型：class。本类直接声明 **6** 条方法/构造，公开字段 **1** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`WallpaperService`。父类的公开方法未重复统计。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `setDrawable(LuaBitmapDrawable drawable)` | `void` | 实例；仅声明 |
| `getHolder()` | `SurfaceHolder` | 实例；仅声明 |
| `getInstance()` | `LuaWallpaperService` | 静态；仅声明 |
| `setEnabled(Context context)` | `void` | 静态；仅声明 |
| `onCreateEngine()` | `Engine` | 实例；仅声明 |
| `onDestroy()` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `mHandler` | `Handler` | final public |
