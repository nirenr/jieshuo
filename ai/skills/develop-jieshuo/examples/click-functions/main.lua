-- 同一 LuaState 中的固定命名函数。避免与内置动作重名。
function jieshuoTutorialNamedStep(focus,index)
  service.speak("命名函数参数 "..tostring(index))
  return true
end
local finished=false
local timeout=service.task(6000,function()
  if not finished then finished=true; service.speak("未收到流程结果") end
end)
service.click({{
  "%jieshuoTutorialNamedStep#2$500",
  function(focus)
    service.speak("直接函数处理完成")
    return nil
  end,
  "%朗读/流程结束$500"
}},function(ok,t,name,idx)
  if finished then return end
  finished=true
  if timeout then timeout.cancel(true) end
  if not ok then service.speak("流程报告失败") end
end)
return true
