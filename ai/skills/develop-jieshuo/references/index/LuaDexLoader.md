# LuaDexLoader — 公开声明索引

Java 全名：`com.androlua.LuaDexLoader`。类型：class。本类直接声明 **11** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/internal.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaDexLoader(LuaContext context)` | `—` | 构造；仅声明 |
| `getTheme()` | `Resources.Theme` | 实例；仅声明 |
| `getClassLoaders()` | `ArrayList<ClassLoader>` | 实例；仅声明 |
| `loadApp(String pkg)` | `LuaDexClassLoader` | 实例；仅声明 |
| `loadLibs()` | `void` | 实例；仅声明 |
| `loadLib(String name)` | `void` | 实例；仅声明 |
| `getLibrarys()` | `HashMap<String, String>` | 实例；仅声明 |
| `loadDex(String path)` | `DexClassLoader` | 实例；仅声明 |
| `loadResources(String path)` | `void` | 实例；仅声明 |
| `getAssets()` | `AssetManager` | 实例；仅声明 |
| `getResources()` | `Resources` | 实例；仅声明 |
