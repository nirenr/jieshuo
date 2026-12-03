-- 固定朗读步骤，不依赖外部控件。
local finished = false
local timeout = service.task(6000,function()
  if not finished then finished=true; service.speak("未收到结束反馈") end
end)
service.click({{"%朗读/第一步$800", "%朗读/第二步$800"}},function(ok,t,name,idx)
  if finished then return end
  finished=true
  if timeout then timeout.cancel(true) end
  if not ok then service.speak("流程报告失败") end
end)
return true
