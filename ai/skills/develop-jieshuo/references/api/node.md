# 节点查找、选择器、遍历和 Android 节点 API

节点类型：`android.view.accessibility.AccessibilityNodeInfo`。解说 service 的查找不是浏览器 DOM、Auto.js selector 或 UIAutomator。Android 节点标准 API 仅作使用指导，系统版本/权限以设备为准。

## 解说查找接口（行为核对）

| 调用 | 返回与注意 |
|---|---|
| `service.findAccessibilityNodeInfo("搜索#1")` | 单节点或 nil。解说选择器支持文字、首尾 `*`、候选 `|`、`#序号`、`@应用限定`、`@包名:id/控件`、`$子节点路径` 等。未指定序号通常最后一项 |
| `service.findAccessibilityNodeInfoByText("搜索")` | Java List<节点>，可能空。支持解说文本匹配语法，不是 Android 自带的简单包含查询 |
| `service.findAccessibilityNodeInfoByText("搜索",0)` | 第一项节点或 nil，Java 参数 i 从 0 开始；-1 为最后项；不能把 `#1` 的序号直接当此参数 |
| `service.findAccessibilityNodeInfoById("com.example:id/search")` | 当前根节点中的 Java List<节点>；必须是真实 ID，不能根据文字推测 |
| `service.findAccessibilityNodeInfoByPinyin("sousuo")` | Java List<节点>，拼音相关查找；按实际页面和拼音结果验证 |
| `service.check("可编辑",node)` | 布尔值，按解说的当前节点条件判断；类型名称使用设备语言的真实内置值 |
| `service.checkParent(node)` | 尝试寻找可执行父级的节点，可能与原节点不同；操作前确认目标范围 |
| `service.isEditable(node)` / `isEditView(node)` | 解说的可编辑节点判定（不一定只看 Android isEditable） |
| `service.isListView(node)` / `isInListView(node)` | 节点是列表 / 位于列表内 |
| `service.isScrollView(node)` / `isInScrollView(node)` | 节点可滚动类别 / 位于滚动容器内 |
| `service.isInWebView(node)` | 是否处于网页节点相关范围 |
| `service.findListView(node)` / `getListView(node)` / `getListViewItem(node)` | 尝试取列表或条目；结果可能 nil，需区分列表与条目 |
| `service.isClickable(node)` | 解说自身的可点击判定，可能包含与普通 node.isClickable 不同的规则 |
| `service.isAccessibilityFocusable(node)` | 解说可无障碍聚焦判断，结果不等于已经聚焦 |
| `service.isSeekBar(node)` | 进度条类别判断 |
| `service.getCustomActions(node)` | API 21+ 读取有 label 的 AccessibilityAction 列表，可能为空；不能直接猜动作 ID |
| `service.accessibilityFocus(node)` / `setAccessibilityFocus(node)` | boolean，尝试改变无障碍焦点，后者有宿主状态副作用；与输入焦点不同 |
| `service.clearAccessibilityFocus(node)` | boolean，尝试清除无障碍焦点 |

**注意选择器存在副作用**：`findAccessibilityNodeInfo` 不是纯查询。以 `%` 或 `>` 开头的字符串可以执行内置动作/打开应用并返回内部占位节点；ByText 也解析 `%`、`&` 条件等。不要把外部输入、语音、网页或任意用户文本直接拼入选择器。读取未知正文时使用节点 `getText()`/`getContentDescription()` 后做 `string.find(...,1,true)` 的纯文本比较。纯查询不要使用功能前缀。

## 节点标准方法（Android 平台）

| 方法 | 返回/用法 |
|---|---|
| `n.getText()` / `n.getContentDescription()` | CharSequence 或 nil，转字符串前判断；输入框实际文字优先 raw getText |
| `n.getClassName()` / `n.getPackageName()` | CharSequence 或 nil |
| `n.getViewIdResourceName()` | API 18+，可能 nil，需系统/服务报告 view ID |
| `n.getParent()` | 父节点或 nil |
| `n.getChildCount()` / `n.getChild(i)` | 子节点数、0 起始子节点或 nil |
| `n.isVisibleToUser()` / `isEnabled()` | 可见/启用状态，非点击结果证明 |
| `n.isClickable()` / `isLongClickable()` / `isScrollable()` | 节点声明的行为能力 |
| `n.isCheckable()` / `isChecked()` / `isSelected()` | 是否可勾选、是否勾选、是否 selected（不同概念） |
| `n.isEditable()` / `isFocused()` / `isAccessibilityFocused()` | 可编辑、输入焦点、无障碍焦点 |
| `n.getTextSelectionStart()` / `getTextSelectionEnd()` | UTF-16 选区偏移，可为 -1 |
| `n.getBoundsInScreen(rect)` | 填充 android.graphics.Rect，无有用返回值；计算坐标前校验区域非空 |
| `n.getActionList()` / `n.performAction(actionId[,bundle])` | API 21+ 列表与动作执行；返回 boolean 是动作结果，不证明后续页面状态 |
| `n.refresh()` | 尝试刷新节点，失败后应重新查找，不继续持有旧节点 |

```lua
require "import"
import "android.view.accessibility.AccessibilityNodeInfo"
local target = service.findAccessibilityNodeInfoByText("搜索", 0)
if target and target.isVisibleToUser() and target.isEnabled() then
  local ok = target.performAction(AccessibilityNodeInfo.ACTION_ACCESSIBILITY_FOCUS)
  if not ok then service.speak("无法定位目标") end
else
  service.speak("当前页面没有目标")
end
```

节点的 `ACTION_CLICK`、`ACTION_FOCUS`、`ACTION_ACCESSIBILITY_FOCUS`、`ACTION_SCROLL_FORWARD`、`ACTION_SCROLL_BACKWARD`、`ACTION_SET_TEXT` 等常量通过导入的类引用，不要硬编码未核对的数字。自定义动作通过 `getCustomActions(node)` 取 label/id，由用户选择后再调用，不能猜测 app 私有动作。Android API 和系统版本要求需设备核对。

## 有限遍历和 Java 集合

```lua
local root = service.getRootInActiveWindow()
local count = 0
local function visit(n, depth)
  if not n or depth > 8 or count >= 100 then return end
  count = count + 1
  -- 仅处理需要的节点字段；不要默认输出完整隐私内容。
  for i = 0, n.getChildCount() - 1 do
    if count >= 100 then break end
    visit(n.getChild(i), depth + 1)
  end
end
visit(root, 0)
service.speak("检查了" .. count .. "个节点")
```

查找返回 Java List 时用 `list.size()` 与 `list.get(i)`（0 起），或 `luajava.astable(list)` 转成 Lua 表后使用 `ipairs`。页面变化、滚动或延时后重新取节点，不无限扫描、不缓存整个树、不在后台线程随意调用 UI 动作。应用的安全窗口、无障碍暴露范围和系统权限限制无法通过此 API 保证绕过。

## 辅助类与区别

`com.nirenr.talkman.util.AccessibilityNodeInfoUtil` 包含静态判断/安全节点访问及实例查找方法；优先使用 service 已公开包装的方法。索引提供 `getParent(node)`、`getChild(node,i)`、`isEditView`、`checkClassName` 等签名候选，实例方法需要正确宿主实例；不要任意 new 内部工具或使用占位节点。完整声明见 [索引](../index/README.md)。

更完整的选择器、条件、副作用和 `@/#` 解析顺序见 [点击选择器](../click/selectors.md)；查询带 `%` 或 `>` 可能执行动作，不能当作纯查询或拼入不可信文字。
