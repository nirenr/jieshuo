# 内置界面、列表、编辑器和对话框

适合 XPK 的 Android UI。先 `require "import"` 并明确导入类；使用宿主 activity，不创建新的 LuaActivity。所有 View 创建、数据刷新放在 UI 线程。示例中的布局 id 与项目隔离，给控件合理标题、文字和读屏标签。

## 1. LuaEditor

`com.androlua.LuaEditor` 构造接收 Android `Context`。它是解说自带代码编辑器，继承 `FreeScrollingTextField`；不等同 Android EditText。

| 调用 | 参数/结果 |
|---|---|
| `LuaEditor(activity)` | 构造编辑器 |
| `setText(CharSequence)` | 设置新的文档内容 |
| `getText()` | `DocumentProvider`，获取字符串用 `tostring(editor.getText())` |
| `getSelectedText()` | 当前选中文字 |
| `insert(index,text)` | 按编辑器文档索引移动光标后粘贴；不是 UTF-8 字节索引 |
| `setSelection(index)` | 单索引光标；受布局时机影响 |
| `gotoLine(line)` | 行号从 1 起，超出最大行数被限制；自己检查正整数 |
| `undo()` / `redo()` | 编辑文档的撤销/重做 |
| `findNext(keyword)` / `findBack(keyword)` | 字符串查找；未找到返回 false，可能显示提示 |
| `setWordWrap(bool)` / `setDark(bool)` | 换行和暗色模式 |
| `addNames(String[])` | 增加识别名称（数组转换需实际验证） |
| `open(filename)` | 文件打开，可能抛出 IOException，存在编码检测；只打开本项目授权文本 |
| `save(filename)` / `save()` | 返回 boolean，但路径为 null 时可能直接 true 无写入；检查真实文件，不作为唯一保存证明 |

最小工具示例：[editor-tool](../../examples/editor-tool/main.lua)。不要自动运行编辑器中的字符串；代码编辑/保存和执行是两件事。

## 2. LuaAdapter / LuaMultiAdapter / LuaArrayAdapter

导入 `com.androlua.LuaAdapter`。常用构造 `LuaAdapter(activity, data, rowLayout)`，或 `LuaAdapter(activity,rowLayout)`；rowLayout 为已导入类组成的 Lua 布局表，data 为 1 起连续表、每行以布局 id 为键的 LuaTable。Android adapter 的 position 从 0 起；`getItem(0)` 读取第一行。`add(item)`、`addAll(items)`、`insert(position,item)`、`remove(position)`、`clear()` 修改数据；insert/remove 的 position 按 Java 0 起，内部转为 Lua 1 起。改 data 表后按需 `notifyDataSetChanged()`，勿在后台线程修改。

`LuaMultiAdapter(activity,data,layouts)` 使用布局数组，数据项 `__type` 是从 1 起的整数布局序号（内部转换为 0 起）；缺失/异常回到第一种。不要使用越界或小数。`LuaArrayAdapter(activity, resource[,Object[]])` 的 resource 是 Lua 布局对象，主要将值绑定到单个 TextView/ImageView，而非同样的多 id 行结构。图片字符串可能触发加载；不要用不可信 URL。

`SingleLineAdapter(Context,String[]/List<String>[可选 resource 重载])` 是简单文本适配器，默认 Android 单行布局；`getItem` 对长文本截为最多 5000 个 Java 字符单元；不适合保存/显示完整长文。提供 resource 时要求符合 TextView 行的实现。通用长文本用适当的多行 TextView。

## 3. 可展开列表 LuaExpandableListAdapter / LuaExAdapter

**本快照重要限制：两参数布局简写构造内部先访问空 groupData 的 LuaState，因此不要使用 `LuaExpandableListAdapter(activity,groupLayout,childLayout)` 或对应 LuaExAdapter 简写。** 使用完整 5 参数构造：

```lua
require "import"
import "android.widget.ExpandableListView"
import "android.widget.TextView"
import "com.androlua.LuaExpandableListAdapter"
local groups={{title="分类一"},{title="分类二"}}
local children={{{title="项目甲"},{title="项目乙"}},{{title="项目丙"}}}
local groupLayout={TextView,id="title",layout_width="match_parent",layout_height="wrap_content"}
local childLayout={TextView,id="title",layout_width="match_parent",layout_height="wrap_content"}
local list=ExpandableListView(activity)
local adapter=LuaExpandableListAdapter(activity,groups,children,groupLayout,childLayout)
list.setAdapter(adapter)
activity.setContentView(list)
```

groups 与 children 必须为非空引用、连续表，children 每组都有一个对应子表。Android group/child position 从 0 起，数据表从 1 起。LuaExAdapter 继承该实现，亦采用完整构造。上述结构经静态核对，仍需真机确认桥接和布局。完整示例见 [expandable-tool](../../examples/expandable-tool/main.lua)。

## 4. LuaDialog

`LuaDialog(Context[,theme])`；在工具优先用 activity。`setTitle(CharSequence)`、`setMessage(CharSequence)`、`setView(View)`、`setItems(List<String> 或 String[])`；列表可取 `getListView()`。`setPositiveButton(text, DialogInterface.OnClickListener)` 等三类 Android 监听器接 `(dialog,which)`；而 `setOnClickListener(LuaDialog.OnClickListener)` 是另一个接口，接 `(LuaDialog,Button)`。不要混淆。具体使用见 [布局和对话框](../api/layout.md)。服务入口显示对话框依赖窗口能力，不能为显示而绕过系统权限。

## 5. Fragment 和 Preference

`LuaFragment` 虽公开 `setLayout(LuaTable)`，但本快照 `loadlayout` 对象未在公开构造/设置方法中初始化；不推荐用它直接创建页面，优先 `activity.setContentView(loadlayout(...))`。

`LuaPreferenceFragment.setPreference(table)` 在 onCreate 前设置：每项首值是 Preference 类，其他 string 键传 Java setter。监听器 `onPreferenceChange(pref,newValue)` 返回 boolean，`onPreferenceClick(pref)` 返回 boolean。它会使用宿主配置/profile 关联的持久化设置，不把它当任意独立项目的安全存储；优先普通 View + 项目独立数据。宿主生命周期方法由 Android 调用，不手动调用来构造。

## 6. LuaWebView

公开类提供 WebView 及若干回调接口，具体构造和监听器看[声明](../index/LuaWebView.md)。该实现包含向页面公开的 Lua 调用/求值桥接，默认不用于加载第三方或不可信内容；不能将 JavaScript 作为解说主入口。若确需 WebView 内容，必须明确用户需求，检查 JS 桥接、TLS、外部导航、权限等安全性；优先 Android 原生控件或经验证的隔离方案。不要把网络页面、语音或用户文本送给任何执行脚本的接口。
