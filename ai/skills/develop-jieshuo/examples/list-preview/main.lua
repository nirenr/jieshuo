-- 插件：读取 Java List，从 0 开始。固定示例目标需按实际页面调整。
local list=service.findAccessibilityNodeInfoByText("搜索")
if not list or list.size()==0 then service.speak("未找到搜索控件");return false end
local labels={}
for i=0,math.min(list.size()-1,4) do
  local n=list.get(i)
  if n then labels[#labels+1]=tostring(service.getText(n) or "") end
end
service.speak("找到"..tostring(list.size()).."项，前五项："..table.concat(labels,"，"))
return true
