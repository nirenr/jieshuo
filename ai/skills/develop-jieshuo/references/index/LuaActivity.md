# LuaActivity — 公开声明索引

Java 全名：`com.androlua.LuaActivity`。类型：class。本类直接声明 **122** 条方法/构造，公开字段 **4** 条。

分类参考：[使用说明](../androlua/host.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`Activity`。父类的公开方法未重复统计。

接口：`LuaBroadcastReceiver.OnReceiveListerer, LuaContext, AdapterView.OnItemClickListener, AdapterView.OnItemLongClickListener`。

未显式声明构造器；Java 默认构造规则不等于可自行创建此宿主或回调对象。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `toPinyin(String s)` | `String` | 实例；仅声明 |
| `getUriForPath(String path)` | `Uri` | 实例；[关联参考](../api/activity.md) |
| `getUriForFile(File path)` | `Uri` | 实例；[关联参考](../api/activity.md) |
| `getAllAppList()` | `String[]` | 实例；仅声明 |
| `getClassLoaders()` | `ArrayList<ClassLoader>` | 实例；仅声明 |
| `getLibrarys()` | `HashMap<String, String>` | 实例；仅声明 |
| `getSharedPreferences(String name, int mode)` | `SharedPreferences` | 实例；仅声明 |
| `onCreate(Bundle savedInstanceState)` | `void` | 实例；仅声明 |
| `setFragment(Fragment fragment)` | `void` | 实例；仅声明 |
| `setItems(String[] items)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setAdapter(ListAdapter adp)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setSingleChoiceItems(CharSequence[] items)` | `void` | 实例；仅声明 |
| `setSingleChoiceItems(CharSequence[] items, int checkedItem)` | `void` | 实例；仅声明 |
| `setMultiChoiceItems(CharSequence[] items)` | `void` | 实例；仅声明 |
| `setMultiChoiceItems(CharSequence[] items, int[] checkedItems)` | `void` | 实例；仅声明 |
| `getListView()` | `ListView` | 实例；[关联参考](../api/activity.md) |
| `setOnItemClickListener(final AdapterView.OnItemClickListener listener)` | `void` | 实例；仅声明 |
| `regGc(LuaGcable obj)` | `void` | 实例；仅声明 |
| `initMain()` | `void` | 实例；仅声明 |
| `setLuaDir(String dir)` | `void` | 实例；仅声明 |
| `getLuaPath()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaPath(String path)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaPath(String dir, String name)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaExtPath(String path)` | `String` | 实例；仅声明 |
| `getLuaExtPath(String dir, String name)` | `String` | 实例；仅声明 |
| `getLuaLpath()` | `String` | 实例；仅声明 |
| `getLuaCpath()` | `String` | 实例；仅声明 |
| `getContext()` | `Context` | 实例；仅声明 |
| `getLuaState()` | `LuaState` | 实例；仅声明 |
| `getDecorView()` | `View` | 实例；[关联参考](../api/activity.md) |
| `getLocalDir()` | `String` | 实例；[关联参考](../api/activity.md) |
| `setLuaExtDir(String dir)` | `void` | 实例；仅声明 |
| `getLuaExtDir()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaExtDir(String name)` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaDir()` | `String` | 实例；[关联参考](../api/activity.md) |
| `getLuaDir(String name)` | `String` | 实例；[关联参考](../api/activity.md) |
| `unZipAssets(String assetName, String outputDirectory)` | `void` | 实例；仅声明 |
| `loadDex(String path)` | `DexClassLoader` | 实例；仅声明 |
| `loadResources(String path)` | `void` | 实例；仅声明 |
| `getAssets()` | `AssetManager` | 实例；仅声明 |
| `loadLib(String name)` | `Object` | 实例；仅声明 |
| `registerReceiver(LuaBroadcastReceiver receiver, IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `registerReceiver(LuaBroadcastReceiver.OnReceiveListerer ltr, IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `registerReceiver(IntentFilter filter)` | `Intent` | 实例；仅声明 |
| `onReceive(Context context, Intent intent)` | `void` | 实例；仅声明 |
| `onContentChanged()` | `void` | 实例；仅声明 |
| `finish()` | `void` | 实例；[关联参考](../api/activity.md) |
| `onKeyDown(int keyCode, KeyEvent event)` | `boolean` | 实例；[关联参考](../api/activity.md) |
| `onKeyUp(int keyCode, KeyEvent event)` | `boolean` | 实例；仅声明 |
| `onKeyLongPress(int keyCode, KeyEvent event)` | `boolean` | 实例；仅声明 |
| `onTouchEvent(MotionEvent event)` | `boolean` | 实例；仅声明 |
| `onCreateOptionsMenu(Menu menu)` | `boolean` | 实例；仅声明 |
| `onOptionsItemSelected(MenuItem item)` | `boolean` | 实例；仅声明 |
| `getOptionsMenu()` | `Menu` | 实例；仅声明 |
| `onMenuItemSelected(int featureId, MenuItem item)` | `boolean` | 实例；仅声明 |
| `onCreateContextMenu(ContextMenu menu, View v, ContextMenu.ContextMenuInfo menuInfo)` | `void` | 实例；仅声明 |
| `onContextItemSelected(MenuItem item)` | `boolean` | 实例；仅声明 |
| `onConfigurationChanged(Configuration newConfig)` | `void` | 实例；仅声明 |
| `getWidth()` | `int` | 实例；[关联参考](../api/activity.md) |
| `getHeight()` | `int` | 实例；[关联参考](../api/activity.md) |
| `getGlobalData()` | `Map` | 实例；仅声明 |
| `newActivity(String path)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path, int in, int out)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(String path, int in, int out, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, int in, int out)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newActivity(int req, String path, int in, int out, Object[] arg)` | `void` | 实例；[关联参考](../api/activity.md) |
| `newTask(LuaObject func)` | `LuaAsyncTask` | 实例；仅声明 |
| `newTask(LuaObject func, LuaObject callback)` | `LuaAsyncTask` | 实例；仅声明 |
| `newTask(LuaObject func, LuaObject update, LuaObject callback)` | `LuaAsyncTask` | 实例；仅声明 |
| `newThread(LuaObject func)` | `LuaThread` | 实例；仅声明 |
| `newThread(LuaObject func, Object[] arg)` | `LuaThread` | 实例；仅声明 |
| `newTimer(LuaObject func)` | `LuaTimer` | 实例；仅声明 |
| `newTimer(LuaObject func, Object[] arg)` | `LuaTimer` | 实例；仅声明 |
| `task(long delay, LuaObject func)` | `LuaAsyncTask` | 实例；仅声明 |
| `task(LuaObject func)` | `LuaAsyncTask` | 实例；仅声明 |
| `task(LuaObject func, LuaObject callback)` | `LuaAsyncTask` | 实例；仅声明 |
| `task(LuaObject func, LuaObject update, LuaObject callback)` | `LuaAsyncTask` | 实例；仅声明 |
| `thread(LuaObject func)` | `LuaThread` | 实例；仅声明 |
| `thread(LuaObject func, Object[] arg)` | `LuaThread` | 实例；仅声明 |
| `timer(LuaObject func, long period)` | `LuaTimer` | 实例；仅声明 |
| `timer(LuaObject func, long period, Object[] arg)` | `LuaTimer` | 实例；仅声明 |
| `timer(LuaObject func, long delay, long period)` | `LuaTimer` | 实例；仅声明 |
| `timer(LuaObject func, long delay, long period, Object[] arg)` | `LuaTimer` | 实例；仅声明 |
| `ticker(final LuaObject func, long period)` | `Ticker` | 实例；[关联参考](../api/activity.md) |
| `loadBitmap(String path)` | `Bitmap` | 实例；仅声明 |
| `setContentView(String layout)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setContentView(String layout, LuaObject env)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setContentView(LuaObject layout)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setContentView(LuaObject layout, LuaObject env)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setContentView(View view)` | `void` | 实例；[关联参考](../api/activity.md) |
| `result(Object[] data)` | `void` | 实例；[关联参考](../api/activity.md) |
| `setDebug(boolean isDebug)` | `void` | 实例；仅声明 |
| `setTitle(CharSequence title)` | `void` | 实例；[关联参考](../api/activity.md) |
| `doFile(String filePath)` | `Object` | 实例；仅声明 |
| `doFile(String filePath, Object[] args)` | `Object` | 实例；仅声明 |
| `doAsset(String name, Object... args)` | `Object` | 实例；仅声明 |
| `runFunc(String funcName, Object... args)` | `Object` | 实例；仅声明 |
| `doString(String funcSrc, Object... args)` | `Object` | 实例；仅声明 |
| `readAsset(String name)` | `byte[]` | 实例；仅声明 |
| `assetsToSD(String InFileName, String OutFileName)` | `void` | 实例；仅声明 |
| `sendMsg(String msg)` | `void` | 实例；仅声明 |
| `sendError(String title, Exception msg)` | `void` | 实例；仅声明 |
| `showToast(String text)` | `void` | 实例；仅声明 |
| `call(String func)` | `void` | 实例；仅声明 |
| `call(String func, Object[] args)` | `void` | 实例；仅声明 |
| `set(String key, Object value)` | `void` | 实例；仅声明 |
| `get(String key)` | `Object` | 实例；仅声明 |
| `push(int what, String s)` | `void` | 实例；仅声明 |
| `push(int what, String s, Object[] args)` | `void` | 实例；仅声明 |
| `call(long no)` | `void` | 实例；仅声明 |
| `onItemClick(AdapterView<?> parent, View view, int position, long id)` | `void` | 实例；仅声明 |
| `onItemLongClick(AdapterView<?> parent, View view, int position, long id)` | `boolean` | 实例；仅声明 |
| `getSharedData(String key)` | `Object` | 实例；[关联参考](../api/activity.md) |
| `getSharedData(String key, Object def)` | `Object` | 实例；[关联参考](../api/activity.md) |
| `setSharedData(String key, Object value)` | `boolean` | 实例；[关联参考](../api/activity.md) |
| `createShortcut(String text, String name)` | `void` | 实例；仅声明 |
| `createShortcut(String text, String name, String icon)` | `void` | 实例；仅声明 |
| `shareFile(String path)` | `void` | 实例；仅声明 |
| `installApk(String path)` | `void` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `luaDir` | `String` | public |
| `handler` | `Handler` | public |
| `status` | `TextView` | public |
| `luaCpath` | `String` | public |
