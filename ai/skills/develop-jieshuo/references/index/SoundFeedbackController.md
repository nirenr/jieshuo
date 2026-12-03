# SoundFeedbackController — 公开声明索引

Java 全名：`com.nirenr.talkman.util.SoundFeedbackController`。共 5 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `generation()` | `long` | 仅声明 |
| `invalidate()` | `void` | 仅声明 |
| `setEnabled(boolean enabled)` | `void` | 仅声明 |
| `configure(int intervalMs, boolean muteAllPoolSounds, boolean verbose)` | `void` | 仅声明 |
| `play(SoundPool pool, int id, float left, float right, int loop, float rate, boolean focus, boolean respectFeedback, boolean externallyMuted, long token)` | `int` | [关联参考](../api/actions.md) |
