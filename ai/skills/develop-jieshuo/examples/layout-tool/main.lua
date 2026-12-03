require "import"
import "android.widget.LinearLayout"
import "android.widget.TextView"
import "android.widget.Button"
activity.setTitle("布局练习")
local ids={}
local layout={LinearLayout,orientation="vertical",layout_width="match_parent",layout_height="match_parent",
  {TextView,id="label",text="尚未点击",textSize="18sp",layout_width="match_parent",layout_height="wrap_content"},
  {Button,text="更新文字",onClick=function() ids.label.setText("已更新") end,layout_width="match_parent",layout_height="wrap_content"},
  {Button,text="关闭",onClick=function() activity.finish() end,layout_width="match_parent",layout_height="wrap_content"}
}
activity.setContentView(loadlayout(layout,ids))
