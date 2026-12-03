require "import"
import "android.widget.ExpandableListView"
import "android.widget.TextView"
import "com.androlua.LuaExpandableListAdapter"
local groups={{title="分类一"},{title="分类二"}}
local children={{{title="项目甲"},{title="项目乙"}},{{title="项目丙"}}}
local groupLayout={TextView,id="title",layout_width="match_parent",layout_height="wrap_content"}
local childLayout={TextView,id="title",layout_width="match_parent",layout_height="wrap_content"}
local view=ExpandableListView(activity)
activity.setTitle("分类列表练习")
view.setAdapter(LuaExpandableListAdapter(activity,groups,children,groupLayout,childLayout))
activity.setContentView(view)
