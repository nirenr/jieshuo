# LuaStringUtil — 公开声明索引

Java 全名：`com.nirenr.talkman.util.LuaStringUtil`。共 13 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `static find(String s, String pat)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static find(String s, String pat, int init)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static find(String s, String pat, int init, boolean fastMatch)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static gmatch(String src, String pat)` | `GMatchAux` | [关联参考](../api/lua-extensions.md) |
| `static gfind(String src, String pat)` | `GMatchAux` | [关联参考](../api/lua-extensions.md) |
| `static sub(String s, int start)` | `String` | [关联参考](../api/lua-extensions.md) |
| `static sub(String s, int start, int end)` | `String` | [关联参考](../api/lua-extensions.md) |
| `static gsub(String src, String p, Object repl)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static gsub(String src, String p, Object repl, int max_s)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static match(String s, String pat)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static match(String s, String pat, int init)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static match(String s, String pat, int init, boolean fastMatch)` | `MatchResult` | [关联参考](../api/lua-extensions.md) |
| `static rep(String s, int n)` | `String` | 仅声明 |
