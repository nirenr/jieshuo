# util.ZipUtil — 公开声明索引

Java 全名：`com.androlua.util.ZipUtil`。类型：class。本类直接声明 **5** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/files.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `zip(String sourceFilePath, String zipFilePath)` | `boolean` | 静态；仅声明 |
| `unzip(String zipPath, String destPath)` | `boolean` | 静态；仅声明 |
| `unzip(File zipFile, String destPath)` | `boolean` | 静态；仅声明 |
| `copy(InputStream input, OutputStream output)` | `void` | 静态；仅声明 |
| `append(String zipFilePath, String appendFilePath)` | `void` | 静态；仅声明 |
