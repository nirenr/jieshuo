# AsyncTaskX — 公开声明索引

Java 全名：`com.androlua.util.AsyncTaskX`。类型：class。本类直接声明 **13** 条方法/构造，公开字段 **2** 条。

分类参考：[使用说明](../androlua/async.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `cancel()` | `boolean` | 实例；仅声明 |
| `setDefaultExecutor(Executor exec)` | `void` | 静态；仅声明 |
| `AsyncTaskX()` | `—` | 构造；仅声明 |
| `AsyncTaskX(Handler handler)` | `—` | 构造；仅声明 |
| `AsyncTaskX(Looper callbackLooper)` | `—` | 构造；仅声明 |
| `getStatus()` | `AsyncTaskX.Status` | 实例；仅声明 |
| `isCancelled()` | `boolean` | 实例；仅声明 |
| `cancel(boolean mayInterruptIfRunning)` | `boolean` | 实例；仅声明 |
| `get()` | `Result` | 实例；仅声明 |
| `get(long timeout, TimeUnit unit)` | `Result` | 实例；仅声明 |
| `execute(Params... params)` | `AsyncTaskX<Params, Progress, Result>` | 实例；仅声明 |
| `executeOnExecutor(Executor exec, Params... params)` | `AsyncTaskX<Params, Progress, Result>` | 实例；仅声明 |
| `execute(Runnable runnable)` | `void` | 静态；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `THREAD_POOL_EXECUTOR` | `Executor` | final public static |
| `SERIAL_EXECUTOR` | `Executor` | final public static |
