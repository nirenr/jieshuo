# Http — 公开声明索引

Java 全名：`com.androlua.Http`。类型：class。本类直接声明 **44** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/network.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `setHeader(HashMap<String, String> header)` | `void` | 静态；仅声明 |
| `setUserAgent(String userAgent)` | `void` | 静态；仅声明 |
| `setReferer(String referer)` | `void` | 静态；仅声明 |
| `setCookie(String cookie)` | `void` | 静态；仅声明 |
| `getHeader()` | `HashMap<String, String>` | 静态；仅声明 |
| `get(String url, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `get(String url, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `get(String url, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `get(String url, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `get(String url, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `get(String url, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `download(String url, String data, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `download(String url, String data, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `download(String url, String data, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `download(String url, String data, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `delete(String url, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, String data, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `post(String url, HashMap<String, String> data, HashMap<String, String> file, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, String cookie, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, String cookie, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, String cookie, String charset, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
| `put(String url, String data, String cookie, String charset, HashMap<String, String> header, LuaObject callback)` | `HttpTask` | 静态；[关联参考](../api/http.md) |
