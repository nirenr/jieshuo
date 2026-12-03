# Android 布局、控件、对话框与菜单

## loadlayout（行为核对）

`require "import"` 后可用 `loadlayout(layout[,root])`。layout 是以已导入的 Java View 类为首项的 Lua 表，子 View 为嵌套表；也支持模块名称。`id="label"` 将 View 绑定到 root 表（省略 root 时为全局）。用独立 ids 表避免命名冲突。`layout_width`/`layout_height` 可用 `match_parent`、`wrap_content`；尺寸可用 `dp`、`sp`、`%w`、`%h` 等约定。onClick 可为 Lua 函数或宿主可解析的函数名。未知属性、样式和枚举必须核对 Android 类及版本。

```lua
require "import"
import "android.widget.LinearLayout"
import "android.widget.TextView"
import "android.widget.Button"
local ids = {}
local layout = {
  LinearLayout,
  orientation="vertical",
  layout_width="match_parent", layout_height="match_parent",
  {TextView, id="label", text="尚未点击", textSize="18sp",
    layout_width="match_parent", layout_height="wrap_content"},
  {Button, text="更新文字", onClick=function() ids.label.setText("已更新") end,
    layout_width="match_parent", layout_height="wrap_content"}
}
activity.setContentView(loadlayout(layout, ids))
```

也可用 `LinearLayout(activity)`、`addView`、`TextView(activity)` 等标准 Android API，不需要 loadlayout。采用 Java 点调用；使用 View 时 `.onClick=function(...)...end` 或 `setOnClickListener` 的接口代理方式。列表回调 `onItemClick(parent,view,position,id)` 的 position 从 0 开始；Lua 表从 1 开始，取 `items[position+1]`。不把 View、LuaAdapter、Java List 与 AccessibilityNodeInfo 混淆。

## 控件常用方法（Android 标准，不是解说专有）

| 对象 | 推荐用法 |
|---|---|
| TextView | `setText`、`getText`（转 tostring）、`setTextSize` |
| EditText | `getText`、`setText`、`setHint`、`setSelection`（UTF-16 索引） |
| Button | `setText`、`setEnabled`、onClick，文字明确描述行为 |
| LinearLayout | `setOrientation(1)` 垂直、`addView` |
| ScrollView | `addView` 单一直接子布局；避免多层滚动嵌套 |
| ListView | `setAdapter`，`setOnItemClickListener`；Android 适配器需核对构造函数 |

解说内置 `com.androlua.LuaAdapter`、`LuaArrayAdapter`、`LuaMultiAdapter`、`LuaExAdapter` 等类，构造和重载见声明索引。先使用最小 View 或原生 ArrayAdapter；复杂适配器的数据表、行布局、通知刷新行为见 [AndroLua UI](../androlua/ui.md)。本基线 LuaExpandableListAdapter/LuaExAdapter 简写构造会先访问空 groupData，使用完整五参数构造。LuaFragment 初始化不完整，优先原生 View。不要凭 AndroLua 第三方文档假定所有类可用。

## 对话框

`service.createDialog()` 返回解说 LuaDialog；可用 `createDialog(title,msg)`、`createDialog(title,String[]/List<String>)`。在服务中显示取决于 Android 窗口权限和当前状态；工具中优先使用 `AlertDialog.Builder(activity)`（Android 标准类）。

```lua
local dialog = service.createDialog("提示", "是否继续练习？")
dialog.setPositiveButton("确定", function(d, which)
  service.speak("已确认")
end)
dialog.setNegativeButton("取消", function(d, which) end)
dialog.show()
```

LuaDialog 有 `setItems`、单选/多选、`setOnItemClickListener`、`show`、`dismiss` 等；Java 数组与接口代理按 [LuaJava](luajava.md) 转换。对话框按钮/列表索引不是业务步骤序号。处理取消、返回及服务未连接。禁止使用窗口覆盖系统授权界面。

`loadmenu(menu,layout,root...)` 和 `loadbitmap` 已确认存在于 import 辅助模块；具体参数见实际环境，复杂菜单优先 Android menu.add/setOnMenuItemClickListener。不要把 HTML/CSS 当作独立工具的默认布局。

## 无障碍要求

标题、按钮、输入提示可朗读；纯图标加 contentDescription；不要用无文字不可聚焦的 View 承载唯一操作；避免用颜色唯一表达状态；需要反馈时优先更新可访问文本，并在 service 可用时适量朗读。保留返回与退出功能。布局、按钮和服务窗口的真实效果必须在 Android 上验证。
