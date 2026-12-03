-- 插件：公开非敏感内容 HTTP 回调模板。默认不联网。
-- 基线 Http 存在 TLS 验证限制，不得用本示例发送密钥或敏感数据。
local url="" -- 仅由用户填入已确认的公开测试 HTTPS URL
if url=="" or not url:match("^https://") then
  service.speak("未设置公开测试地址，本次未联网")
  return false
end
require "import"
import "com.androlua.Http"
local done=false
local request
local timeout=service.task(15000,function()
  if done then return end
  done=true
  if request then request.cancel() end
  service.speak("公开请求超时")
end)
local ok, result=pcall(function()
  return Http.get(url,function(code,body,cookie,headers)
    if done then return end
    done=true
    if timeout then timeout.cancel(true) end
    if code and code>=200 and code<300 then
      -- 只报告状态，不自动朗读任意网络内容。
      service.speak("公开请求已返回，状态"..tostring(code))
    else service.speak("公开请求失败，状态"..tostring(code)) end
  end)
end)
if ok then request=result
else
  done=true
  if timeout then timeout.cancel(true) end
  service.speak("无法启动公开请求")
end
return true
