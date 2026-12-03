-- 插件：用户主动触发，仅本机朗读，最多 120 个 Unicode 码点。
local text=service.getAllText(0)
text=tostring(text or "")
if text=="" then service.speak("没有可读取的页面文字"); return false end
if utf8.len(text) and utf8.len(text)>120 then text=utf8.sub(text,1,120).."，其余已省略" end
service.speak(text)
return true
