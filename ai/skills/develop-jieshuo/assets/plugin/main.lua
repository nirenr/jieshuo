local focus = node or service.getFocusView()
if focus == nil then
  service.speak("当前没有可读取的焦点")
  return true
end
local text = service.getText(focus)
if text == nil or tostring(text) == "" then
  service.speak("这个焦点没有可读取的文字")
else
  service.speak(tostring(text))
end
return true
