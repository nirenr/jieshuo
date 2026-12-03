# com.androlua 类目录（含 util 子包）

本表由实际公开类型索引生成。顶层类的行为范围参照分类正文；公开嵌套类型多为监听器、内部回调或数据结构，不默认单独构造。以下所有链接均指向本包实际文件。

| Java 全名 | 方法/构造 | 角色及限制 |
|---|---:|---|
| [`com.androlua.Download`](../index/Download.md) | 18 | [下载包装，空 start() 与覆盖风险](network.md) |
| [`com.androlua.Download.OnDownloadCompleteListener`](../index/Download.OnDownloadCompleteListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](network.md) |
| [`com.androlua.GifDecoder`](../index/GifDecoder.md) | 17 | [线程解码，GifAction 回调](graphics.md) |
| [`com.androlua.GifDecoder.GifAction`](../index/GifDecoder.GifAction.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](graphics.md) |
| [`com.androlua.GifDecoder.GifFrame`](../index/GifDecoder.GifFrame.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](graphics.md) |
| [`com.androlua.Http`](../index/Http.md) | 44 | [HTTP 重载与 TLS 风险](network.md) |
| [`com.androlua.Http.HttpTask`](../index/Http.HttpTask.md) | 2 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](network.md) |
| [`com.androlua.LoadingDrawable`](../index/LoadingDrawable.md) | 7 | [视觉加载图形](graphics.md) |
| [`com.androlua.LuaActivity`](../index/LuaActivity.md) | 122 | [已有工具 activity；不能自行 new](host.md) |
| [`com.androlua.LuaActivity.MainHandler`](../index/LuaActivity.MainHandler.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](host.md) |
| [`com.androlua.LuaActivityX`](../index/LuaActivityX.md) | 0 | [LuaActivity 空派生类，查父类](host.md) |
| [`com.androlua.LuaAdapter`](../index/LuaAdapter.md) | 21 | [单布局表行适配器](ui.md) |
| [`com.androlua.LuaAnimation`](../index/LuaAnimation.md) | 1 | [变换回调可能同帧多次](graphics.md) |
| [`com.androlua.LuaApplication`](../index/LuaApplication.md) | 98 | [进程宿主，不改全局/授权](host.md) |
| [`com.androlua.LuaArrayAdapter`](../index/LuaArrayAdapter.md) | 6 | [单 View 绑定数据](ui.md) |
| [`com.androlua.LuaAssetLoader`](../index/LuaAssetLoader.md) | 3 | [内部模块加载](internal.md) |
| [`com.androlua.LuaAsyncTask`](../index/LuaAsyncTask.md) | 9 | [异步工作/完成回调](async.md) |
| [`com.androlua.LuaBitmap`](../index/LuaBitmap.md) | 19 | [位图加载，资源和内存边界](graphics.md) |
| [`com.androlua.LuaBitmapDrawable`](../index/LuaBitmapDrawable.md) | 16 | [图片 Drawable，缓存和 gc](graphics.md) |
| [`com.androlua.LuaBroadcastReceiver`](../index/LuaBroadcastReceiver.md) | 2 | [广播监听，接口拼写 OnReceiveListerer](async.md) |
| [`com.androlua.LuaBroadcastReceiver.OnReceiveListerer`](../index/LuaBroadcastReceiver.OnReceiveListerer.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](async.md) |
| [`com.androlua.LuaCameraView`](../index/LuaCameraView.md) | 19 | [旧相机 SurfaceView，权限](graphics.md) |
| [`com.androlua.LuaCameraView2`](../index/LuaCameraView2.md) | 26 | [相机 Fragment，宿主依赖](graphics.md) |
| [`com.androlua.LuaCameraView2.ConfirmationDialog`](../index/LuaCameraView2.ConfirmationDialog.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](graphics.md) |
| [`com.androlua.LuaCameraView2.ErrorDialog`](../index/LuaCameraView2.ErrorDialog.md) | 2 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](graphics.md) |
| [`com.androlua.LuaClient`](../index/LuaClient.md) | 9 | [明文 socket 按行读写](network.md) |
| [`com.androlua.LuaClient.OnReadLineListener`](../index/LuaClient.OnReadLineListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](network.md) |
| [`com.androlua.LuaContentObserver`](../index/LuaContentObserver.md) | 5 | [构造注册，回调 cursor 关闭](async.md) |
| [`com.androlua.LuaContentObserver.OnChangeListener`](../index/LuaContentObserver.OnChangeListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](async.md) |
| [`com.androlua.LuaContext`](../index/LuaContext.md) | 26 | [宿主上下文接口](host.md) |
| [`com.androlua.LuaDexClassLoader`](../index/LuaDexClassLoader.md) | 2 | [动态加载，默认不使用](internal.md) |
| [`com.androlua.LuaDexLoader`](../index/LuaDexLoader.md) | 11 | [动态加载，默认不使用](internal.md) |
| [`com.androlua.LuaDialog`](../index/LuaDialog.md) | 39 | [对话框，区分两类回调](ui.md) |
| [`com.androlua.LuaDialog.OnClickListener`](../index/LuaDialog.OnClickListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaDrawable`](../index/LuaDrawable.md) | 6 | [绘制函数与返回函数缓存](graphics.md) |
| [`com.androlua.LuaEditActivity`](../index/LuaEditActivity.md) | 6 | [宿主编辑 Activity](host.md) |
| [`com.androlua.LuaEditor`](../index/LuaEditor.md) | 39 | [代码编辑器，getText 为 DocumentProvider](ui.md) |
| [`com.androlua.LuaEnhancer`](../index/LuaEnhancer.md) | 5 | [类增强，默认不使用](internal.md) |
| [`com.androlua.LuaExAdapter`](../index/LuaExAdapter.md) | 2 | [继承可展开适配器，同样用完整构造](ui.md) |
| [`com.androlua.LuaExpandableListAdapter`](../index/LuaExpandableListAdapter.md) | 22 | [用五参数构造，避免空 groupData](ui.md) |
| [`com.androlua.LuaFileObserver`](../index/LuaFileObserver.md) | 4 | [文件观察者，停止监听](async.md) |
| [`com.androlua.LuaFileObserver.OnEventListener`](../index/LuaFileObserver.OnEventListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](async.md) |
| [`com.androlua.LuaFragment`](../index/LuaFragment.md) | 3 | [布局初始化缺口，不推荐](ui.md) |
| [`com.androlua.LuaGcable`](../index/LuaGcable.md) | 1 | [资源清理接口](host.md) |
| [`com.androlua.LuaLexer`](../index/LuaLexer.md) | 14 | [词法分析，不是语法执行](internal.md) |
| [`com.androlua.LuaMultiAdapter`](../index/LuaMultiAdapter.md) | 20 | [多布局 __type 1 起](ui.md) |
| [`com.androlua.LuaPreferenceFragment`](../index/LuaPreferenceFragment.md) | 6 | [依赖宿主配置，独立工具慎用](ui.md) |
| [`com.androlua.LuaPrint`](../index/LuaPrint.md) | 2 | [宿主输出](internal.md) |
| [`com.androlua.LuaResources`](../index/LuaResources.md) | 29 | [资源包装，不自行替换宿主资源](host.md) |
| [`com.androlua.LuaRunnable`](../index/LuaRunnable.md) | 21 | [独立执行环境](async.md) |
| [`com.androlua.LuaServer`](../index/LuaServer.md) | 6 | [监听 socket，非默认环回](network.md) |
| [`com.androlua.LuaServer.OnReadLineListener`](../index/LuaServer.OnReadLineListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](network.md) |
| [`com.androlua.LuaService`](../index/LuaService.md) | 95 | [已有 service 的父类](host.md) |
| [`com.androlua.LuaThread`](../index/LuaThread.md) | 21 | [线程及 LuaState](async.md) |
| [`com.androlua.LuaTimer`](../index/LuaTimer.md) | 14 | [定时任务](async.md) |
| [`com.androlua.LuaTimerTask`](../index/LuaTimerTask.md) | 13 | [定时任务实例](async.md) |
| [`com.androlua.LuaTokenTypes`](../index/LuaTokenTypes.md) | 0 | [词法 token 枚举](internal.md) |
| [`com.androlua.LuaUtil`](../index/LuaUtil.md) | 49 | [本地文件及工具方法](files.md) |
| [`com.androlua.LuaWallpaperService`](../index/LuaWallpaperService.md) | 6 | [宿主壁纸服务](host.md) |
| [`com.androlua.LuaWallpaperSetting`](../index/LuaWallpaperSetting.md) | 0 | [宿主壁纸设置](host.md) |
| [`com.androlua.LuaWebView`](../index/LuaWebView.md) | 20 | [带脚本桥接，不加载未知内容](ui.md) |
| [`com.androlua.LuaWebView.AdsFilter`](../index/LuaWebView.AdsFilter.md) | 2 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaWebView.JsInterface`](../index/LuaWebView.JsInterface.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaWebView.LuaWebViewClient`](../index/LuaWebView.LuaWebViewClient.md) | 17 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaWebView.OnDownloadCompleteListener`](../index/LuaWebView.OnDownloadCompleteListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaWebView.OnDownloadStartListener`](../index/LuaWebView.OnDownloadStartListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.LuaWebView.OnSourceSetListener`](../index/LuaWebView.OnSourceSetListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](ui.md) |
| [`com.androlua.Main`](../index/Main.md) | 3 | [宿主入口](host.md) |
| [`com.androlua.NineBitmapDrawable`](../index/NineBitmapDrawable.md) | 8 | [九宫格位图边界](graphics.md) |
| [`com.androlua.Rhino`](../index/Rhino.md) | 4 | [JS 辅助，不作为插件入口](internal.md) |
| [`com.androlua.SingleLineAdapter`](../index/SingleLineAdapter.md) | 6 | [单行文本，长文字可能截断](ui.md) |
| [`com.androlua.Ticker`](../index/Ticker.md) | 11 | [周期监听，单实例线程一次启动](async.md) |
| [`com.androlua.Ticker.OnTickListener`](../index/Ticker.OnTickListener.md) | 1 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](async.md) |
| [`com.androlua.ZipUtil`](../index/ZipUtil.md) | 2 | [区分两个包，ZIP 路径安全](files.md) |
| [`com.androlua.util.AsyncTaskX`](../index/AsyncTaskX.md) | 13 | [内部任务基类](async.md) |
| [`com.androlua.util.AsyncTaskX.Status`](../index/AsyncTaskX.Status.md) | 0 | [公开成员类型；查看签名，按父类/回调使用，不默认构造](async.md) |
| [`com.androlua.util.RSASecurity`](../index/RSASecurity.md) | 3 | [宿主加密辅助，不涉及授权](internal.md) |
| [`com.androlua.util.RootUtil`](../index/RootUtil.md) | 4 | [系统权限辅助，默认不使用](internal.md) |
| [`com.androlua.util.TimerTaskX`](../index/TimerTaskX.md) | 8 | [内部定时任务](async.md) |
| [`com.androlua.util.TimerX`](../index/TimerX.md) | 12 | [内部定时基类](async.md) |
| [`com.androlua.util.ZipUtil`](../index/util.ZipUtil.md) | 5 | [区分两个包，ZIP 路径安全](files.md) |
