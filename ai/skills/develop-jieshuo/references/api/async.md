# 异步、定时器与线程

`ctx` 代表当前的 `service` 或 `activity`。不同宿主可用方法以运行时和声明索引为准。Android UI 主线程不能用 sleep、无限循环等待网络、OCR 或控件出现。任务开始不等于任务成功。

| 调用（行为核对） | 参数与结果 |
|---|---|
| `ctx.task(delay, callback)` | 延时毫秒，在后台等待后回调；返回 LuaAsyncTask；用正延时 |
| `ctx.task(worker[,callback])` | 后台 Lua 任务，独立 LuaState；callback 接收任务结果 |
| `ctx.task(worker, update, callback)` | 增加进度回调；进度发出方式需按实际任务环境测试 |
| `ctx.newTask(...)` | 创建任务对象，不等同已启动，具体重载见索引 |
| `ctx.thread(worker[,args])` | LuaThread，通常创建并启动；args Java Object[]；新状态 |
| `ctx.timer(worker,period)` / `ctx.timer(worker,delay,period[,args])` | LuaTimer，单位毫秒，启动周期执行；后台新状态 |
| `ctx.ticker(callback,period)` | Ticker，由 Handler 分发回调；调用即启动 |
| `task(worker,...args,callback)` | require import 后的辅助全局，最后函数为完成回调；不假定可捕获 UI 对象 |
| `task(delay,callback)` | 辅助全局的延时形式 |
| `service.getHandler()` | Android Handler，用 Runnable 代理 postDelayed/removeCallbacks |

后台函数通过字节码在独立 LuaState 中运行，不能依赖原来闭包的任意 upvalue、View、AccessibilityNodeInfo 或当前全局变量；将纯数据显式传入。回调应处理失败、退出、过期响应，重新检查页面/目标。优先单次 task；周期任务要保存对象并停止，避免泄漏与重复执行。

```lua
-- service 环境，延时后重新查询焦点
service.task(500, function()
  local current = service.getFocusView()
  if current ~= nil then
    local text=service.getText(current)
    if text~=nil and tostring(text)~="" then service.speak(tostring(text)) end
  end
end)
```

```lua
-- activity 工具环境，退出时取消自己的周期任务
local ticker
local count=0
local function start()
  if ticker then return end
  ticker=activity.ticker(function()
    count=count+1
    -- 更新本工具的 View（若还在显示）
  end,1000)
end
function onDestroy()
  if ticker then ticker.stop(); ticker=nil end
end
```

`LuaAsyncTask.cancel(true)`（继承的异步任务取消），`LuaTimer.stop()`、`Ticker.stop()`；HTTP 的 HttpTask 有无参 `cancel()`。不同对象不要混用。取消可能不立即中断正在运行的操作，也可能不再回调；超时状态需独立设置。`LuaThread` 生命周期和消息接口见声明索引，不做无上限后台监控。`task/thread/timer` 的路径重载及 worker 全局注入随宿主变化，复杂例子要测试。

自定义 Handler 例：`local r=luajava.createProxy("java.lang.Runnable",{run=function() ... end})`；`handler.postDelayed(r,500)`；必要时 `handler.removeCallbacks(r)`，保存同一代理引用。不得将不可信文字编译为 worker。
