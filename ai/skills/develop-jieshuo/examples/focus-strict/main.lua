-- 插件：只朗读真实无障碍焦点，不把窗口根节点回退视为焦点。
local n = node or service.getFocusView()
if not n or not n.isAccessibilityFocused() then
  service.speak("没有可确认的无障碍焦点")
  return false
end
local text=service.getText(n)
if not text or tostring(text)=="" then
  service.speak("焦点没有可读文字")
  return false
end
service.speak(tostring(text))
return true
