# LuaLexer — 公开声明索引

Java 全名：`com.androlua.LuaLexer`。类型：class。本类直接声明 **14** 条方法/构造，公开字段 **8** 条。

分类参考：[使用说明](../androlua/internal.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaLexer(CharSequence src)` | `—` | 构造；仅声明 |
| `yyline()` | `int` | 实例；仅声明 |
| `yycolumn()` | `int` | 实例；仅声明 |
| `yychar()` | `int` | 实例；仅声明 |
| `LuaLexer(java.io.Reader in)` | `—` | 构造；仅声明 |
| `yyclose()` | `void` | 实例；仅声明 |
| `yyreset(java.io.Reader reader)` | `void` | 实例；仅声明 |
| `yystate()` | `int` | 实例；仅声明 |
| `yybegin(int newState)` | `void` | 实例；仅声明 |
| `yytext()` | `String` | 实例；仅声明 |
| `yycharat(int pos)` | `char` | 实例；仅声明 |
| `yylength()` | `int` | 实例；仅声明 |
| `yypushback(int number)` | `void` | 实例；仅声明 |
| `advance()` | `LuaTokenTypes` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `YYEOF` | `int` | final public static |
| `YYINITIAL` | `int` | final public static |
| `xSHEBANG` | `int` | final public static |
| `xDOUBLE_QUOTED_STRING` | `int` | final public static |
| `xSINGLE_QUOTED_STRING` | `int` | final public static |
| `xBLOCK_STRING` | `int` | final public static |
| `xCOMMENT` | `int` | final public static |
| `xBLOCK_COMMENT` | `int` | final public static |
