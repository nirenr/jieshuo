# LuaWebView — 公开声明索引

Java 全名：`com.androlua.LuaWebView`。类型：class。本类直接声明 **20** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/ui.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`WebView`。父类的公开方法未重复统计。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `isWebViewDestroyed()` | `boolean` | 实例；仅声明 |
| `LuaWebView(Context context)` | `—` | 构造；仅声明 |
| `getSource()` | `String` | 实例；仅声明 |
| `loadUrl(String url)` | `void` | 实例；仅声明 |
| `getCurrUrl()` | `String` | 实例；仅声明 |
| `setOnSourceSetListener(OnSourceSetListener listener)` | `void` | 实例；仅声明 |
| `setAdsFilter(LuaFunction<Boolean> filter)` | `void` | 实例；仅声明 |
| `setAdsFilter(AdsFilter filter)` | `void` | 实例；仅声明 |
| `setProgressBarEnabled(boolean visibility)` | `void` | 实例；仅声明 |
| `setProgressBar(ProgressBar pb)` | `void` | 实例；仅声明 |
| `setDownloadListener(DownloadListener listener)` | `void` | 实例；仅声明 |
| `setOnDownloadStartListener(final OnDownloadStartListener listener)` | `void` | 实例；仅声明 |
| `setOnDownloadCompleteListener(OnDownloadCompleteListener listener)` | `void` | 实例；仅声明 |
| `destroy()` | `void` | 实例；仅声明 |
| `onKeyDown(int keyCode, KeyEvent event)` | `boolean` | 实例；仅声明 |
| `setOnKeyListener(View.OnKeyListener l)` | `void` | 实例；仅声明 |
| `addJSInterface(JsInterface object, String name)` | `void` | 实例；仅声明 |
| `addJsInterface(JsInterface object, String name)` | `void` | 实例；仅声明 |
| `setWebViewClient(LuaWebViewClient client)` | `void` | 实例；仅声明 |
| `openFile(String dir)` | `void` | 实例；仅声明 |
