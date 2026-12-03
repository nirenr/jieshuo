local text = tostring(cmd or "")
text = text:match("^%s*(.-)%s*$") or ""
if text == "复述练习" then
  service.speak("请在复述练习后说出内容")
  return true
end
local content = text:match("^复述练习%s*(.+)$")
if content == nil then return false end
content = content:match("^%s*(.-)%s*$") or ""
if content == "" then
  service.speak("请在复述练习后说出内容")
  return true
end
service.speak("你说的是，" .. content)
return true
