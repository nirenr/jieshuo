-- 插件：中文文本处理，只读取当前节点文字，不修改页面。
local focus=node or service.getFocusView()
if not focus then service.speak("没有焦点");return false end
local text=tostring(service.getText(focus) or "")
local len=utf8.len(text)
if not len or len==0 then service.speak("没有有效文字");return false end
service.speak("共"..tostring(len).."个 Unicode 码点，前十个是"..utf8.sub(text,1,10))
return true
