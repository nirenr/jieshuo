-- 插件：用户明确授权单次全屏 OCR 后使用。
-- 先核对实际 OCR 引擎隐私设置。默认不识别、不上传、不保存。
local user_confirmed=false -- 用户确认引擎/权限及单次识别后改为 true
if not user_confirmed then service.speak("尚未确认识别引擎及截图授权");return false end
require "import"
local finished=false
local function finish(message)
  if finished then return end
  finished=true
  service.speak(message)
end
local timeout=service.task(20000,function() finish("识别尚未确认完成，请检查权限或识别设置") end)
local ok=pcall(function()
  local listener=luajava.createProxy("com.nirenr.talkman.ai.OcrResult$OCRListener",{
    onDone=function(result)
      if finished then return end
      if timeout then timeout.cancel(true) end
      local text=result and tostring(result.getString() or "") or ""
      if text=="" then finish("没有识别到文字")
      else finish(text) end
    end,
    onError=function(message)
      if timeout then timeout.cancel(true) end
      finish("识别失败，请检查识别设置")
    end
  })
  service.ocrScreen(listener)
end)
if not ok then
  if timeout then timeout.cancel(true) end
  finish("无法启动识别")
end
return true
