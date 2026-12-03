require "import"
import "android.widget.TextView"
import "com.androlua.LuaDrawable"
local view=TextView(activity)
view.setText("蓝色绘制练习（装饰背景）")
local d=LuaDrawable(function(canvas,paint,self)
  paint.setColor(0xFF3B82F6)
  canvas.drawRect(0,0,120,60,paint)
end)
view.setBackground(d)
activity.setTitle("绘图练习")
activity.setContentView(view)
