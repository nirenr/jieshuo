# LuaUtil — 公开声明索引

Java 全名：`com.androlua.LuaUtil`。类型：class。本类直接声明 **49** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/files.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `captureScreen(Context activity)` | `Bitmap` | 静态；仅声明 |
| `readAsset(Context context, String name)` | `byte[]` | 静态；仅声明 |
| `readAll(InputStream input)` | `byte[]` | 静态；仅声明 |
| `assetsToSD(Context context, String InFileName, String OutFileName)` | `void` | 静态；仅声明 |
| `copyFile(String from, String to)` | `void` | 静态；仅声明 |
| `copyFile(InputStream in, OutputStream out)` | `boolean` | 静态；仅声明 |
| `copyDir(String from, String to)` | `boolean` | 静态；仅声明 |
| `copyDir(File from, File to)` | `boolean` | 静态；仅声明 |
| `rmDir(File dir)` | `boolean` | 静态；仅声明 |
| `rmDir(File dir, String ext)` | `void` | 静态；仅声明 |
| `rmFile(File dir, String[] ext)` | `void` | 静态；仅声明 |
| `rmFile(File dir, String[] ext, boolean all)` | `void` | 静态；仅声明 |
| `readZip(String zippath, String filepath)` | `byte[]` | 静态；仅声明 |
| `readZip(InputStream zippath, String filepath)` | `byte[]` | 静态；仅声明 |
| `readZipFile(String zippath, String filepath)` | `LuaString` | 静态；仅声明 |
| `readApkFile(String filepath)` | `LuaString` | 静态；仅声明 |
| `getMD5(String in)` | `String` | 静态；仅声明 |
| `getMD5(byte[] buffer)` | `String` | 静态；仅声明 |
| `getFileMD5(String file)` | `String` | 静态；仅声明 |
| `getFileMD5(File file)` | `String` | 静态；仅声明 |
| `getFileMD5(InputStream in)` | `String` | 静态；仅声明 |
| `getFileSha1(String file)` | `String` | 静态；仅声明 |
| `getFileSha1(File file)` | `String` | 静态；仅声明 |
| `getFileSha1(InputStream in)` | `String` | 静态；仅声明 |
| `unZip(String SourceDir)` | `void` | 静态；仅声明 |
| `unZip(String SourceDir, String extDir)` | `void` | 静态；仅声明 |
| `unZip(String SourceDir, String extDir, String fileExt)` | `void` | 静态；仅声明 |
| `zip(String sourceFilePath)` | `boolean` | 静态；仅声明 |
| `zip(String sourceFilePath, String zipFilePath)` | `boolean` | 静态；仅声明 |
| `unZipBase64(String source, String extDir)` | `boolean` | 静态；仅声明 |
| `zipToBase64(String sourceFilePath)` | `String` | 静态；仅声明 |
| `zip(String[] sourceFilePath, String zipFilePath, String zipFileName)` | `boolean` | 静态；仅声明 |
| `zip(String sourceFilePath, ArrayList<String> fs, String zipFilePath, String zipFileName)` | `boolean` | 静态；仅声明 |
| `zip(String sourceFilePath, String zipFilePath, String zipFileName)` | `boolean` | 静态；仅声明 |
| `readAll(String mPath)` | `String` | 静态；仅声明 |
| `save(String path, String text)` | `void` | 静态；仅声明 |
| `printStackTrace(String s)` | `void` | 静态；仅声明 |
| `toString(JSONArray a)` | `String` | 静态；仅声明 |
| `checkStorage(Activity activity)` | `void` | 静态；仅声明 |
| `checkStorage(TalkManAccessibilityService activity)` | `boolean` | 静态；仅声明 |
| `rename(File file, File file1)` | `void` | 静态；仅声明 |
| `checkStorage2(Context activity)` | `boolean` | 静态；仅声明 |
| `isAbi64()` | `boolean` | 静态；仅声明 |
| `getUUID()` | `String` | 静态；仅声明 |
| `getRatio()` | `float` | 静态；仅声明 |
| `getScale()` | `float` | 静态；仅声明 |
| `getFileName(@NonNull Context context, @Nullable Uri uri)` | `String` | 静态；仅声明 |
| `getMimeType(String filePath)` | `String` | 静态；仅声明 |
| `scanFile(Context context, String filePath)` | `void` | 静态；仅声明 |
