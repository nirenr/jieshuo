# HTTP、JSON 与联网安全

## 重要安全限制

本次基线的 `com.androlua.Http` 静态初始化关闭了默认 HTTPS 证书和主机名验证，且会影响进程级 HttpsURLConnection 默认行为。**不能把此 Http 封装视为安全的密钥传输接口。** 不建议在此基线上使用它发送 API 密钥、口令、个人文字、OCR 图片、剪贴板或敏感数据。不要通过再次关闭证书校验解决网络问题。敏感联网需要目标版本修复并验证 TLS，或使用确认独立、安全的网络实现。单纯 URL 为 https 不足以保证安全。以下签名用于兼容性参考和用户主动请求的公开非敏感数据。

## Http 封装（行为核对）

`require "import"; import "com.androlua.Http"`。Java 静态方法 dot 调用；返回 HttpTask（不是响应正文）。常用重载：

| 调用 | 参数 |
|---|---|
| `Http.get(url, callback)` | GET |
| `Http.get(url, headers, callback)` | headers 为 HashMap<String,String> |
| `Http.get(url,cookie,charset,headers,callback)` | 显式 cookie、字符集、请求头 |
| `Http.post(url,data,callback)` | data 为 String；可加 HashMap 请求头 |
| `Http.post(url,dataMap,headers,callback)` | Java HashMap 表单；基线拼接 key=value，不能当作自动正确 URL 编码 |
| `Http.put(url,data[,headers],callback)` | String 数据 |
| `Http.delete(url[,headers],callback)` | DELETE；必须用户确认，不能用于未授权对象 |
| `Http.download(url,path[,headers],callback)` | 写到指定路径；确认用户授权、权限和覆盖行为 |
| `request.cancel()` | 取消该 HttpTask |

完整重载见索引。不要使用 `Http.setHeader/setCookie/setUserAgent` 改变全局默认值来影响其他插件。每次请求使用自己的头。上传/多文件重载存在但不在本版推荐范围，须核对文件权限、格式、明确授权及 TLS。

响应回调通常 `(code, body, cookie, headers)`；body 可能是 LuaString（字节）或字符串（字符集）；异常可能仅 `(-1,error)`，download 成功通常 `(code,path,headers)`。先检查 HTTP 状态 200–299，再验证响应格式；不是收到正文就算成功。不要打印密钥或响应中的敏感数据。回调取消后可能不执行。

示例参见 `examples/http-preview/`（默认不联网，用户填入明确的公开测试地址才可启用）。

## JSON（Android 标准类）

```lua
require "import"
import "org.json.JSONObject"
local payload=JSONObject()
payload.put("message", "公开测试文本")
local encoded=tostring(payload.toString())
local ok, obj=pcall(function() return JSONObject(encoded) end)
if ok then
  local value=tostring(obj.optString("message", ""))
end
```

数组用 JSONArray，Java JSON 对象不是 Lua table。复杂数值重载使用明确类型；nil 与 JSONObject.NULL 不等同。`com.nirenr.talkman.JsonUtil` 公开方法见声明索引；不猜测通用 `json.decode/encode` 模块默认存在。URL 参数要正规编码（`java.net.URLEncoder.encode` 用于表单值，不是整 URL）。不要执行从网络返回的 Lua 字符串。
