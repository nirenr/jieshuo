# GlobalActionAutomator — 公开声明索引

Java 全名：`com.nirenr.talkman.util.GlobalActionAutomator`。共 26 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `GlobalActionAutomator(@NonNull Handler handler)` | `constructor` | 仅声明 |
| `setService(TalkManAccessibilityService service)` | `void` | 仅声明 |
| `setScreenMetrics(ScreenMetrics screenMetrics)` | `void` | 仅声明 |
| `back()` | `boolean` | 仅声明 |
| `home()` | `boolean` | 仅声明 |
| `powerDialog()` | `boolean` | 仅声明 |
| `notifications()` | `boolean` | 仅声明 |
| `quickSettings()` | `boolean` | 仅声明 |
| `recents()` | `boolean` | 仅声明 |
| `splitScreen()` | `boolean` | 仅声明 |
| `gesture(final long start, final long duration, int[]... points)` | `boolean` | 仅声明 |
| `gestures(GestureDescription.StrokeDescription... strokes)` | `boolean` | 仅声明 |
| `cancel()` | `void` | 仅声明 |
| `click(int x, int y)` | `boolean` | [关联参考](../api/actions.md) |
| `click(int[] xy)` | `boolean` | [关联参考](../api/actions.md) |
| `press(int x, int y, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `longClick(int x, int y)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(int x1, int y1, int x2, int y2, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `doubleSwipe(int x1, int y1, int x2, int y2, final int delay)` | `boolean` | 仅声明 |
| `swipe2(int x1, int y1, int x2, int y2, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(int x1, int y1, int x2, int y2, int delay, int loop)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(int x1, int y1, int x2, int y2, int delay, int loop, String app)` | `boolean` | [关联参考](../api/actions.md) |
| `rawClick(int x, int y, int delay)` | `boolean` | 仅声明 |
| `rawClick(int[] xy, int delay)` | `boolean` | 仅声明 |
| `rawClick(int[] xy, int delay, long start)` | `boolean` | 仅声明 |
| `longHold(int x, int y)` | `boolean` | 仅声明 |
