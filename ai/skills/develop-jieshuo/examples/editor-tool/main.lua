require "import"
import "com.androlua.LuaEditor"
local editor=LuaEditor(activity)
activity.setTitle("代码编辑练习")
editor.setText("-- 这里只编辑，不自动执行代码\n")
editor.setWordWrap(true)
activity.setContentView(editor)
