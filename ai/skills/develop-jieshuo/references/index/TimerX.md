# TimerX — 公开声明索引

Java 全名：`com.androlua.util.TimerX`。类型：class。本类直接声明 **12** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `TimerX(String name, boolean isDaemon)` | `—` | 构造；仅声明 |
| `TimerX(String name)` | `—` | 构造；仅声明 |
| `TimerX(boolean isDaemon)` | `—` | 构造；仅声明 |
| `TimerX()` | `—` | 构造；仅声明 |
| `cancel()` | `void` | 实例；仅声明 |
| `purge()` | `int` | 实例；仅声明 |
| `schedule(TimerTaskX task, Date when)` | `void` | 实例；仅声明 |
| `schedule(TimerTaskX task, long delay)` | `void` | 实例；仅声明 |
| `schedule(TimerTaskX task, long delay, long period)` | `void` | 实例；仅声明 |
| `schedule(TimerTaskX task, Date when, long period)` | `void` | 实例；仅声明 |
| `scheduleAtFixedRate(TimerTaskX task, long delay, long period)` | `void` | 实例；仅声明 |
| `scheduleAtFixedRate(TimerTaskX task, Date when, long period)` | `void` | 实例；仅声明 |
