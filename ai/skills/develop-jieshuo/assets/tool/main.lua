require "import"
import "android.widget.LinearLayout"
import "android.widget.TextView"
import "android.widget.Button"
activity.setTitle("计数练习")
local count = 0
local layout = LinearLayout(activity)
layout.setOrientation(1)
local label = TextView(activity)
local function refresh()
  label.setText("当前计数：" .. tostring(count))
end
refresh()
layout.addView(label)
local add = Button(activity)
add.setText("增加")
add.onClick = function() count = count + 1; refresh() end
layout.addView(add)
local reset = Button(activity)
reset.setText("归零")
reset.onClick = function() count = 0; refresh() end
layout.addView(reset)
local close = Button(activity)
close.setText("关闭")
close.onClick = function() activity.finish() end
layout.addView(close)
activity.setContentView(layout)
