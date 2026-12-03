# LuaBitmap — 公开声明索引

Java 全名：`com.androlua.LuaBitmap`。类型：class。本类直接声明 **19** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/graphics.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `setCacheTime(long time)` | `void` | 静态；仅声明 |
| `getCacheTime()` | `long` | 静态；仅声明 |
| `checkCache(LuaContext context, String url)` | `boolean` | 静态；仅声明 |
| `getLocalBitmap(String url)` | `Bitmap` | 静态；仅声明 |
| `getLocalBitmap(LuaContext context, String url)` | `Bitmap` | 静态；仅声明 |
| `getHttpBitmap(String url)` | `Bitmap` | 静态；仅声明 |
| `getHttpBitmap(LuaContext context, String url)` | `Bitmap` | 静态；仅声明 |
| `getAssetBitmap(Context context, String name)` | `Bitmap` | 静态；仅声明 |
| `getBitmap(LuaContext context, String path)` | `Bitmap` | 静态；仅声明 |
| `decodeScale(int IMAGE_MAX_SIZE, File fis)` | `Bitmap` | 静态；仅声明 |
| `decodeScale(int IMAGE_MAX_SIZE, byte[] fis)` | `byte[]` | 静态；仅声明 |
| `decodeScale(float ratio, byte[] fis)` | `byte[]` | 静态；仅声明 |
| `scaleBitmapToMaxSide(Bitmap bitmap, float ratio)` | `Bitmap` | 静态；仅声明 |
| `scaleBitmapToMaxSide(Bitmap bitmap, int maxSide)` | `Bitmap` | 静态；仅声明 |
| `getScaleBitmapToMaxSide(int originalWidth, int originalHeight, int maxSide)` | `float` | 静态；仅声明 |
| `getImageFromPath(String filePath)` | `Bitmap` | 静态；仅声明 |
| `getBitmapFromFile(File file, int width, int height)` | `Bitmap` | 静态；仅声明 |
| `removeBitmap(Bitmap obj)` | `void` | 静态；仅声明 |
| `decodeScale(int IMAGE_MAX_SIZE, Bitmap b)` | `byte[]` | 静态；仅声明 |
