-- 工具：保存本项目独有的计数值。
require "import"
import "android.widget.LinearLayout"
import "android.widget.TextView"
import "android.widget.Button"
activity.setTitle("记忆计数练习")
local key="example.jieshuo.skillv2.counter"
local count=tonumber(activity.getSharedData(key,"0")) or 0
local layout=LinearLayout(activity)
layout.setOrientation(1)
local label=TextView(activity)
layout.addView(label)
local function refresh(message)
  label.setText("当前计数："..tostring(count)..(message and ("，"..message) or ""))
end
local function save(value)
  if activity.setSharedData(key,tostring(value)) then count=value;refresh("已保存")
  else refresh("保存失败") end
end
local function button(text,callback)
  local b=Button(activity)
  b.setText(text)
  b.onClick=callback
  layout.addView(b)
end
refresh()
button("增加",function() save(count+1) end)
button("归零",function() save(0) end)
button("关闭",function() activity.finish() end)
activity.setContentView(layout)
