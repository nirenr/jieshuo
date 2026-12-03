# 解说 service API：焦点、文本、应用、状态

`service` 为 `com.nirenr.talkman.TalkManAccessibilityService`，继承 `com.androlua.LuaService`，并继承 Android AccessibilityService。以下为静态行为核对的常用调用。服务入口可用；独立工具中必须先检查 `service ~= nil`。Java 返回 null 通常变为 nil；void 没有可依赖的 Lua 返回值。

## 焦点、窗口与页面读取

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.getFocusView()` | 节点或 nil | 解说当前焦点；可能刷新缓存、退回根节点，甚至调整失效编辑模式。不是严格的目标存在判断 |
| `service.findFocusView()` | 节点或 nil | 尝试系统无障碍焦点或缓存，再回退根节点 |
| `service.findFocusView(def)` | 节点或 def | 尝试系统无障碍焦点，失败用传入默认节点 |
| `service.getRootInActiveWindow()` | 节点或 nil | 活动窗口根，异常时可能返回当前焦点所在窗口根 |
| `service.getRootInActiveWindow(node)` | 节点或 nil | 优先活动窗口；目标节点在其他窗口时尝试向上找其根 |
| `service.getRootNode(node)` | 节点或 nil | 尝试节点所在窗口的根；异常时有限向上回溯 |
| `service.getRootNodeInfo()` | 节点或 nil | 可能使用缓存根；需要最新页面时优先重新查活动窗口 |
| `service.getNodeTree()` | Java ArrayList<AccessibilityNodeInfo> | 当前活动窗口节点树的收集结果，不保证所有屏幕像素/虚拟内容可访问 |
| `service.getText(node)` | String | 解说处理过的文本，可含子节点、标签、缓存及 ID 回退；nil 节点返回空字符串。并非原始 EditText 内容 |
| `service.getNodeInfoText(node)` | String 或 nil | 处理后的单节点文字；受内容/图像/节点类型过滤影响 |
| `service.getRawNodeInfoText(node)` | String 或 nil | 优先描述，描述空或可编辑时优先原文本；不是所有节点的纯 getText |
| `service.getRawNodeInfoText3(node)` | String | 描述优先，其次文本，无则空；实现直接解引用，须确保 node 非 nil |
| `service.getNodeInfoLabel(node)` | String | 自定义标签或 ID 派生文字，不等于实际界面标签 |
| `service.getAllText(minLength)` | String | 采集当前页面文字，过滤内容黑名单，逐项长度严格大于 minLength（Java 字符长度），以逗号和换行追加 |
| `service.getAllTextList()` | Java ArrayList<String> | 页面采集列表，不能假设对应整篇可见文章 |
| `service.getAllTextList(focus)` | Java ArrayList<String> | 按给定焦点相关扫描，须传非 nil 节点；不等于按任意子树读取 |
| `service.getAllTextSplitList(node)` | Java ArrayList<String> | 按节点相关拆分文字列表，用于分段浏览 |
| `service.getWebAllText(minLength)` | String | 网页相关文字采集并过滤，按换行分隔 |
| `service.getWebAllTextList()` | Java ArrayList<String> | 网页文字列表，当前页面必须暴露相应节点 |
| `service.getEditText()` | 节点或 nil | 查找当前可编辑节点；可能改变焦点。不能默认是用户期望的输入框 |
| `service.getAllEditTextList()` / `getAllEditTextList(node)` | Java ArrayList<AccessibilityNodeInfo> | 搜集输入框，后者从指定节点范围；应通过标签/ID 校验具体目标 |

**严格焦点读取**：若任务只允许对真正无障碍焦点操作，优先检查注入节点并验证 `isAccessibilityFocused()`；对根节点回退不执行高影响动作。获取页面所有文字是读取当前可访问内容，不要自动上传给外部 AI。示例见 `examples/focus-strict/main.lua`、`examples/page-preview/main.lua`。

## 应用和环境

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.getAppName()` / `getAppName(node)` | String | 当前焦点或指定节点所在应用的显示名，未知为空 |
| `service.getAppName(packageName)` | String | 由包名解析显示名；不存在为空 |
| `service.getPackageName(node)` | String | 获取节点包名，异常/空节点需防护；与 Android Context 无参 getPackageName 区分 |
| `service.getAllAppList()` | Java ArrayList<String> | 解说记录的应用名称列表；应用缓存可能尚未准备好 |
| `service.startApp(name)` / `startApp2(name)` | boolean | 尝试按显示名（拼音映射）或包名启动，2 版减少部分失败提示；true 只表示发起启动 |
| `service.getWidth()` / `getHeight()` | int | 服务宿主宽高，坐标边界受布局/系统栏影响 |
| `service.getDisplayWidth()` / `getDisplayHeight()` | int | 显示宽高，用于比例坐标转换 |
| `service.isLandscape()` | boolean | 横屏判断；布局变化后重新读取 |
| `service.getHandler()` | Handler | 宿主处理器，延时 Runnable 见 [异步](async.md) |
| `service.getGestureId()` / `getGestureId2()` | int | 当前手势状态相关编号；不要自行推断编号映射 |
| `service.getGesturePackage()` | String | 当前手势包相关状态，具体情境需实际方案验证 |
| `service.toPinyin(text)` | String | 以解说的拼音转换实现处理文本；多音字不保证唯一 |
| `service.openUrl(url)` | void | 启动外部 URL 处理；只接受用户确认的安全 HTTPS URL，不当网络请求接口 |

## 读屏状态与导航

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.isEnabled()` | boolean | 解说内部启用状态，不等于 Android 所有权限都存在 |
| `service.isAutoRead()` / `isAutoReadEnabled()` | boolean | 自动朗读状态与可用设置分别判断 |
| `service.isEditMode()` / `isCharMode()` / `isSelectionMode()` | boolean | 编辑、逐字、选取状态；不能用其中一项替代另一项 |
| `service.isScreenOn()` | boolean | 屏幕是否处于开启状态 |
| `service.isSpeaking()` | boolean | TTS 当前说话状态，不能作为某条任务完成的唯一条件 |
| `service.isSpeeching()` / `isSpeaking2()` | boolean | 宿主内部朗读状态的不同判断；不要混用作精确队列完成事件 |
| `service.toNext()` / `toPrevious()` | boolean | 解说顺序焦点移动；包含读屏列表/网页规则 |
| `service.toNext(node,child)` / `toPrevious(node,child)` | boolean | 从给定节点按子节点策略导航；不能猜测 child 对复杂布局的全部影响 |
| `service.toNextChar()` / `toPreviousChar()` | boolean | 向后/向前移动文字字符，受当前文本模式影响 |
| `service.toNextWord()` / `toPreviousWord()` | boolean | 移动词 |
| `service.toNextLine()` / `toPreviousLine()` | boolean | 移动行 |
| `service.toNextParagraph()` / `toPreviousParagraph()` | boolean | 移动段 |
| `service.toNextRow()` / `toPreviousRow()` | boolean | 宿主按行/条目的移动动作，非任意字符串索引 |
| `service.toTextStart()` / `toTextEnd()` | boolean | 当前文字范围开始/末尾 |
| `service.toNextPage()` / `toPreviousPage()` | boolean | 解说下一/上一页动作 |
| `service.toBack()` / `toHome()` / `toRecents()` / `toNotifications()` | void | 系统/读屏导航动作，状态变化后重新取节点；非所有情景等同于系统原生返回 |

更多节点属性与查找见 [node.md](node.md)，操作与语音见 [actions.md](actions.md)。设置开关类的公开方法在声明索引中仅用于检索，不推荐插件任意改动；需要更改具体设置时先明确用户授权、原状态和恢复策略。
