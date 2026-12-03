-- 两个候选流程；均只聚焦。请按实际页面替换标签。
local reported = false
local timeout=service.task(5000,function()
  if not reported then reported=true; service.speak("未收到结果") end
end)
service.click({
  {"<搜索#1$300"},
  {"<查找#1$300"}
}, function(ok,t,name,idx)
  if reported then return end
  reported=true
  if timeout then timeout.cancel(true) end
  service.speak(ok and "定位流程结束，请核对焦点" or "未找到练习控件")
end)
return true
