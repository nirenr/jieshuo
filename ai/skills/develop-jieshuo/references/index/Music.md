# Music — 公开声明索引

Java 全名：`com.nirenr.talkman.util.Music`。共 23 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `static setVolume(float vol)` | `void` | 仅声明 |
| `setPlayList(PlayList list)` | `void` | 仅声明 |
| `getNameList()` | `ArrayList<String>` | 仅声明 |
| `play(int idx)` | `void` | [关联参考](../api/actions.md) |
| `static release()` | `void` | 仅声明 |
| `static getInstance()` | `Music` | 仅声明 |
| `searchRadio(String name)` | `void` | 仅声明 |
| `searchAudio(String name)` | `void` | 仅声明 |
| `search(String name)` | `void` | 仅声明 |
| `play(String path)` | `void` | [关联参考](../api/actions.md) |
| `next()` | `boolean` | 仅声明 |
| `static isPlaying()` | `boolean` | 仅声明 |
| `stop()` | `void` | [关联参考](../api/actions.md) |
| `pause()` | `void` | 仅声明 |
| `start()` | `void` | 仅声明 |
| `onDone(HttpUtil.HttpResult result)` | `void` | 仅声明 |
| `onCompletion(MediaPlayer mp)` | `void` | 仅声明 |
| `previous()` | `boolean` | 仅声明 |
| `searchUniAudio(JSONArray jsonArray)` | `void` | 仅声明 |
| `searchKugou(String key)` | `void` | 仅声明 |
| `searchXimalaya(String key)` | `void` | 仅声明 |
| `searchQQ(String key)` | `void` | 仅声明 |
| `searchKg(String key)` | `void` | 仅声明 |
