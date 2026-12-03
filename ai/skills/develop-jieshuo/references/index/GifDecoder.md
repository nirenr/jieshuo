# GifDecoder — 公开声明索引

Java 全名：`com.androlua.GifDecoder`。类型：class。本类直接声明 **17** 条方法/构造，公开字段 **6** 条。

分类参考：[使用说明](../androlua/graphics.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Thread`。父类的公开方法未重复统计。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `GifDecoder(byte[] data, GifAction act)` | `—` | 构造；仅声明 |
| `GifDecoder(String is, GifAction act)` | `—` | 构造；仅声明 |
| `GifDecoder(InputStream is, GifAction act)` | `—` | 构造；仅声明 |
| `run()` | `void` | 实例；仅声明 |
| `free()` | `void` | 实例；仅声明 |
| `getStatus()` | `int` | 实例；仅声明 |
| `parseOk()` | `boolean` | 实例；仅声明 |
| `getDelay(int n)` | `int` | 实例；仅声明 |
| `getDelays()` | `int[]` | 实例；仅声明 |
| `getFrameCount()` | `int` | 实例；仅声明 |
| `getImage()` | `Bitmap` | 实例；仅声明 |
| `getLoopCount()` | `int` | 实例；仅声明 |
| `getFrameImage(int n)` | `Bitmap` | 实例；仅声明 |
| `getCurrentFrame()` | `GifFrame` | 实例；仅声明 |
| `getFrame(int n)` | `GifFrame` | 实例；仅声明 |
| `reset()` | `void` | 实例；仅声明 |
| `next()` | `GifFrame` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `STATUS_PARSING` | `int` | final public static |
| `STATUS_FORMAT_ERROR` | `int` | final public static |
| `STATUS_OPEN_ERROR` | `int` | final public static |
| `STATUS_FINISH` | `int` | final public static |
| `width` | `int` | public |
| `height` | `int` | public |
