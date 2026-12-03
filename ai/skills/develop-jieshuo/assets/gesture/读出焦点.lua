local focus = node or service.getFocusView()
if focus == nil then return false end
local text = service.getText(focus)
if text == nil or tostring(text) == "" then return false end
service.speak(tostring(text))
return true
