-- 插件：只聚焦指定控件。把“搜索”替换成实际页面标签。
-- 内层是顺序表，回调不等于页面业务完成。
local finished=false
local function done(message)
  if finished then return end
  finished=true
  service.speak(message)
end
local timeout=service.task(8000,function() done("定位流程尚未确认完成，请检查当前页面") end)
local started=service.click({{"<搜索#1>5$500"}},function(ok, buttons, name, idx)
  if timeout then timeout.cancel(true) end
  if ok then done("流程已结束，请核对当前焦点") else done("未能完成定位") end
end)
if not started and not finished then
  -- 调度器也可能稍后回调；不立即重复调用。
end
return true
