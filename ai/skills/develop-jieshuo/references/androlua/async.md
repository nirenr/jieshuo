# AndroLua 异步、计时与监听

先读 [宿主异步 API](../api/async.md)；优先 `activity.task` / `service.task` 和明确的主线程回调。类索引用于查询构造/重载，不用内部 AsyncTaskX 实现替代宿主约定。不要跨 LuaState 分享节点或直接从工作线程修改 View。

| 类 | 说明 |
|---|---|
| LuaAsyncTask | 宿主任務封装；工作函数与完成回调签名按宿主 `task` 重载，取消需要保留自己的任务对象 |
| LuaRunnable / LuaThread | Lua 线程与独立执行环境，不能假定自动共享原 Lua 全局变量；传简单数据并回到 UI 线程更新 |
| LuaTimer / LuaTimerTask | 定时任务与任务清理；不要用不可停止的周期任务阻塞主线程 |
| Ticker | `Ticker()`；`setPeriod(ms)` / `setInterval(ms)`（正毫秒），`setOnTickListener`，`start()`、`stop()`、`setEnabled(bool)`。创建时绑定 Handler，要求有效 Looper；一个实例的内部 Thread 只能 start 一次，停止后重建。停止可能仍有已排队回调，另设 active 标志 |
| util.AsyncTaskX / TimerX / TimerTaskX | 内部基类与 Java 生命周期；业务默认使用宿主封装，不能直接按 public 生命周期调用 |

## Ticker 示例（工具）

```lua
require "import"
import "com.androlua.Ticker"
local active=true
local tick=Ticker()
tick.setPeriod(1000)
tick.setOnTickListener(luajava.createProxy("com.androlua.Ticker$OnTickListener",{
  onTick=function()
    if active then
      -- 只更新自己的 UI，不阻塞，不循环朗读。
    end
  end
}))
tick.start()
function onDestroy()
  active=false
  tick.stop()
end
```

完整计数器见 [ticker-tool](../../examples/ticker-tool/main.lua)。某些工具可能较早收到退出回调，保留 active 标志及停止入口，复开重新构造。

## 观察者与广播

- `LuaFileObserver(path[,mask])`；`setOnEventListener(listener)`，回调 `onEvent(event,path)`。继承 FileObserver 的 `startWatching()`/`stopWatching()`；path 可能 nil 或相对路径，仅监控自己项目的目录；不要据事件文本访问外部任意路径。回调不应直接更新 UI。
- `LuaBroadcastReceiver(listener)` 使用真实接口拼写 `com.androlua.LuaBroadcastReceiver$OnReceiveListerer`，方法 `onReceive(context,intent)`。通过已有合法 Context 注册与注销；Android 不同版本动态广播注册限制需核对，默认仅接收本应用明确需要的广播，不接收或处理敏感数据。
- `LuaContentObserver(LuaContext, uri)` 的 uri 可为 String/Uri；构造即注册监听。`setOnChangeListener` 回调 `(selfChange,uri,cursor)`；宿主查询后会关闭 cursor，回调内只读取已授权的必要数据，不保留 cursor 供异步使用。`gc()` 注销。它不适合作为任意系统数据库访问方式，权限及数据最小化必须遵守。

回调代理方法名和 Java 类型看各类的公开成员接口索引。没有权限/资源时给用户明确反馈并停止自己的任务，不频繁重试或改变全局设置。
