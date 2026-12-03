# JsonUtil — 公开声明索引

Java 全名：`com.nirenr.talkman.JsonUtil`。共 19 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `static reset2()` | `void` | 仅声明 |
| `static readName(String path)` | `Map<String, String>` | 仅声明 |
| `static read(String path)` | `Map<String, String>` | 仅声明 |
| `static read2(String path)` | `Map<String, String>` | 仅声明 |
| `static save(String path, Map<String, String> map)` | `void` | 仅声明 |
| `static save(String path, JSONObject json)` | `void` | 仅声明 |
| `static load(String path)` | `ArrayList<String>` | 仅声明 |
| `static save(String path, List<String> map)` | `boolean` | 仅声明 |
| `static saveText(String path, List<String> map)` | `void` | 仅声明 |
| `static reset()` | `void` | 仅声明 |
| `static loadJson(String dir, String path)` | `OcrResult.OcrItem[]` | 仅声明 |
| `static loadJson(String path)` | `OcrResult.OcrItem[]` | 仅声明 |
| `static load(String dir, String path)` | `TimerData` | 仅声明 |
| `static toMap(JSONObject json)` | `HashMap<String, Object>` | 仅声明 |
| `static readCmd(Context context)` | `HashMap<String, String>` | 仅声明 |
| `static getCmd(TalkManAccessibilityService service, String menu)` | `String` | 仅声明 |
| `static toSet(JSONArray array)` | `Set<String>` | 仅声明 |
| `static loadHistoryData(String path)` | `ArrayList<HistoryData>` | 仅声明 |
| `static saveHistoryData(String path, ArrayList<HistoryData> history)` | `void` | 仅声明 |
