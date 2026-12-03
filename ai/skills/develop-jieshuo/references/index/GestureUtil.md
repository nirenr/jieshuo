# GestureUtil — 公开声明索引

Java 全名：`com.nirenr.talkman.util.GestureUtil`。共 15 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `static isRotorGesture(int gestureId)` | `boolean` | 仅声明 |
| `static isRotorGestureName(String name)` | `boolean` | 仅声明 |
| `static clear()` | `void` | [关联参考](../api/actions.md) |
| `static clearNameMap()` | `void` | 仅声明 |
| `static getNameMap()` | `HashMap<String, String>` | 仅声明 |
| `static getDefMap()` | `HashMap<String, String>` | 仅声明 |
| `static getDefMap2(String g, String k)` | `String` | 仅声明 |
| `GestureUtil(TalkManAccessibilityService service)` | `constructor` | 仅声明 |
| `reload()` | `boolean` | 仅声明 |
| `loadGesturePackage(String path)` | `boolean` | 仅声明 |
| `loadGesturePackage(Set<String> path)` | `void` | 仅声明 |
| `doGestureFile(int gestureId, AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `hasGestureFling(int gestureId, AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `getGestureFling(int gestureId, AccessibilityNodeInfo focusView)` | `String` | 仅声明 |
| `doGestureFile(int mGestureId, int gestureId, AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
