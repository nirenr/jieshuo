# RootUtil — 公开声明索引

Java 全名：`com.androlua.util.RootUtil`。类型：class。本类直接声明 **4** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/internal.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `haveRoot()` | `boolean` | 静态；仅声明 |
| `root()` | `boolean` | 静态；仅声明 |
| `execRootCmd(String cmd)` | `String` | 静态；仅声明 |
| `execRootCmdSilent(String cmd)` | `int` | 静态；仅声明 |
