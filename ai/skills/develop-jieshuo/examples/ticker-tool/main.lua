require "import"
import "android.widget.TextView"
import "android.widget.LinearLayout"
import "android.widget.Button"
import "com.androlua.Ticker"
local ids={}
activity.setContentView(loadlayout({LinearLayout,orientation="vertical",layout_width="match_parent",layout_height="match_parent",
  {TextView,id="label",text="已计时 0 秒",layout_width="match_parent",layout_height="wrap_content"},
  {Button,id="stop",text="停止",layout_width="match_parent",layout_height="wrap_content"}},ids))
activity.setTitle("定时计数练习")
local active=true
local n=0
local tick=Ticker()
local function stop()
  if active then
    active=false
    tick.stop()
    ids.label.setText("已停止，计数 "..tostring(n))
  end
end
tick.setPeriod(1000)
tick.setOnTickListener(luajava.createProxy("com.androlua.Ticker$OnTickListener",{
  onTick=function()
    if active then
      n=n+1
      ids.label.setText("计数 "..tostring(n))
      if n>=10 then stop() end
    end
  end
}))
ids.stop.setOnClickListener(function(v) stop() end)
function onDestroy()
  if active then active=false; tick.stop() end
end
tick.start()
