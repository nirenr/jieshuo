-- 插件：对话框和回调。用户主动打开，取消无副作用。
local d=service.createDialog("确认练习", "是否朗读练习完成？")
d.setPositiveButton("确定",function(dialog,which) service.speak("练习完成") end)
d.setNegativeButton("取消",function(dialog,which) end)
d.show()
return true
