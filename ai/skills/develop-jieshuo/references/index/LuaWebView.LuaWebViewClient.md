# LuaWebView.LuaWebViewClient — 公开声明索引

Java 全名：`com.androlua.LuaWebView.LuaWebViewClient`。类型：interface。本类直接声明 **17** 条方法/构造，公开字段 **15** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `shouldOverrideUrlLoading(WebView view, String url)` | `boolean` | 实例；仅声明 |
| `onPageStarted(WebView view, String url, Bitmap favicon)` | `void` | 实例；仅声明 |
| `onPageFinished(WebView view, String url)` | `void` | 实例；仅声明 |
| `onLoadResource(WebView view, String url)` | `void` | 实例；仅声明 |
| `shouldInterceptRequest(WebView view, String url)` | `WebResourceResponse` | 实例；仅声明 |
| `onTooManyRedirects(WebView view, Message cancelMsg, Message continueMsg)` | `void` | 实例；仅声明 |
| `onReceivedError(WebView view, int errorCode, String description, String failingUrl)` | `void` | 实例；仅声明 |
| `onFormResubmission(WebView view, Message dontResend, Message resend)` | `void` | 实例；仅声明 |
| `doUpdateVisitedHistory(WebView view, String url, boolean isReload)` | `void` | 实例；仅声明 |
| `onReceivedSslError(WebView view, SslErrorHandler handler, SslError error)` | `void` | 实例；仅声明 |
| `onProceededAfterSslError(WebView view, SslError error)` | `void` | 实例；仅声明 |
| `onReceivedClientCertRequest(WebView view, ClientCertRequest handler, String host_and_port)` | `void` | 实例；仅声明 |
| `onReceivedHttpAuthRequest(WebView view, HttpAuthHandler handler, String host, String realm)` | `void` | 实例；仅声明 |
| `shouldOverrideKeyEvent(WebView view, KeyEvent event)` | `boolean` | 实例；仅声明 |
| `onUnhandledKeyEvent(WebView view, KeyEvent event)` | `void` | 实例；仅声明 |
| `onScaleChanged(WebView view, float oldScale, float newScale)` | `void` | 实例；仅声明 |
| `onReceivedLoginRequest(WebView view, String realm, String account, String args)` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `ERROR_UNKNOWN` | `int` | final public static |
| `ERROR_HOST_LOOKUP` | `int` | final public static |
| `ERROR_UNSUPPORTED_AUTH_SCHEME` | `int` | final public static |
| `ERROR_AUTHENTICATION` | `int` | final public static |
| `ERROR_PROXY_AUTHENTICATION` | `int` | final public static |
| `ERROR_CONNECT` | `int` | final public static |
| `ERROR_IO` | `int` | final public static |
| `ERROR_TIMEOUT` | `int` | final public static |
| `ERROR_REDIRECT_LOOP` | `int` | final public static |
| `ERROR_UNSUPPORTED_SCHEME` | `int` | final public static |
| `ERROR_FAILED_SSL_HANDSHAKE` | `int` | final public static |
| `ERROR_BAD_URL` | `int` | final public static |
| `ERROR_FILE` | `int` | final public static |
| `ERROR_FILE_NOT_FOUND` | `int` | final public static |
| `ERROR_TOO_MANY_REQUESTS` | `int` | final public static |
