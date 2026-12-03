# 点击、手势注入、输入、复制、语音和解说功能调用

所有操作仅在用户指定页面/节点执行。UI 行为不能保证由返回 true 推导业务完成；对输入、点击等操作先验证目标、再检查页面状态。

## 点击、滑动和焦点

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.click(node)` | boolean | 先尝试定位焦点，再按节点中心模拟点击（Android 7+ 且服务支持），否则尝试 ACTION_CLICK；与纯节点动作不同 |
| `service.toClick(node)` | boolean | 设置无障碍焦点并执行节点 ACTION_CLICK；可能朗读焦点 |
| `service.tap(node)` | boolean | 尝试节点中心的坐标手势，需要有效屏幕范围和 Android 7+ 手势能力 |
| `service.click2(node)` | void | 先检查父节点再尝试 click；无布尔成功返回 |
| `service.toClick6(node)` | void | 尝试可操作父级/单个子节点/原节点等；可能选中不同层级，不能当精确点击 |
| `service.longClick(node)` / `longClick(x,y)` | boolean | 节点中心长按或坐标长按；权限和版本限制 |
| `service.click(intX,intY)` | boolean | 像素点击，API 24+ 且手势能力可用 |
| `service.click(doubleX,doubleY)` | void | 双精度重载；两数均不大于 1 时按显示宽高比例转像素，否则转整数；应限制输入范围 0..1 或有效像素，不能依赖返回 true |
| `service.press(intX,intY,ms)` | boolean | 指定像素按住指定毫秒 |
| `service.press(doubleX,doubleY,ms)` | void | 比例/像素的双精度重载，同上 |
| `service.press(node,ms)` | boolean | 当前节点相关长按，检查节点及范围 |
| `service.swipe(x1,y1,x2,y2,ms)` | boolean | 整数重载为像素；double 重载四个值均 <=1 时按屏幕比例换算；实际注入需 Android 7+ |
| `service.swipe2(x1,y1,x2,y2,ms)` | boolean | 另一滑动实现，有整数和 double 重载；没有需求时优先 swipe |
| `service.scrollForward(node)` / `scrollBackward(node)` | boolean | 解说滚动动作，受节点及列表模式影响 |
| `service.scrollForward(node,listener)` / `scrollBackward(node,listener)` | boolean | 带 `OnScrolledListener.onScrolled(node) -> boolean` 的重载；全局监听/失败和异步边界需设备验证 |
| `service.click(LuaTable[,callback])` | boolean | 自动化按钮表执行器，不是简单坐标点击，见 [click-flow](click-flow.md) |

整数/浮点桥接重载可能出现歧义；优先节点操作，坐标需要按屏幕布局检查。用户希望“一次点击”时不要无限重试或连续发送多次点击。`node.performAction` 与 `service.click(node)` 的行为不同，按需求选择。

## 编辑、选取、剪贴板

| 调用 | 返回与注意 |
|---|---|
| `service.setText(node,text)` | boolean，尝试设置整个编辑框内容（会替换）。可能先改变焦点；需确认 node 的编辑属性及用户授权 |
| `service.setText(text)` | boolean，先查找编辑框再替换；存在多输入框时优先指定节点版本 |
| `service.insert(node,text)` / `insertText(node,text)` | boolean，尝试在选区结束位置插入或走粘贴分支。**存在已经设置文字但最终返回 false 的路径**，不能简单根据 false 重试，否则可能重复插入 |
| `service.paste(node,text)` | boolean，写入剪贴板并尝试粘贴；非编辑节点可能回退其他编辑框，不应把它用于未确认目标 |
| `service.paste(node)` / `paste()` | boolean，按当前剪贴板粘贴到指定/自动查找编辑框 |
| `service.paste(text)` | boolean，查找编辑框后粘贴指定文字；注意重载，不传 nil 作单参 |
| `service.clear(node)` | boolean，清空输入框；可能回退其他编辑框，必须用户明确要求，不作为普通初始化 |
| `service.getSelectionText()` | String，解说当前选区文本，不一定与其他应用原始系统选区一致 |
| `service.getSelectionStart()` / `getSelectionEnd()` | int，解说选区内部偏移，按 Java 字符索引语义处理 |
| `service.setSelection(node,index)` | void，改变解说选区状态并尝试 Android ACTION_SET_SELECTION；index 为 Java/UTF-16 偏移，不直接使用 Lua 字节长度 |
| `service.copy(text)` / `copy()` | boolean，复制明确文本或当前选区/焦点，更新系统剪贴板及解说历史，并可能结束选取模式 |
| `service.appendCopy(text)` / `appendCopy()` | boolean，追加到剪贴板/历史；影响原剪贴板内容 |
| `service.getClipboardList()` | Java ArrayList<String>，解说剪贴板历史，不是当前剪贴板单个文本；只在用户明确要求时读取必要部分 |
| `service.addFavorites(text)` / `getFavoritesList()` | boolean / Java ArrayList<String>，收藏及读取收藏历史；不要未经同意写入或外传 |

`service.copy` 对某些特殊前缀的文本还会触发指令确认对话框；对任意外来文字不应无条件使用它复制。若只做普通文字复制，先确认内容类型；需要保留原剪贴板应明确告知，不在后台恢复/覆盖用户最新内容。用于朗读/搜索的文字应优先保持在局部变量中。

## 朗读及反馈

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.speak(text)` | void | 提交普通朗读文本；受设置、服务状态、字典等影响；不等待播放结束 |
| `service.speak(resourceId)` | void | int 重载是资源 ID，不是要朗读的数字。数字先 `tostring` |
| `service.asyncSpeak(text)` | void | 宿主异步朗读处理；不等于后台线程任意可调用的保证 |
| `service.appendSpeak(text)` | void | 追加朗读队列，依设置而定 |
| `service.postSpeak(ms,text)` | void | 毫秒延时后调用 speak |
| `service.rawSpeak(text)` / `ttsSpeak(text)` | void | 不同语音处理路径；除非明确需要相关行为，优先普通 speak |
| `service.splitSpeak(text)` / `splitSpeak(text,slow)` | void | 分段朗读，有慢速选项；不作完成事件 |
| `service.getLastSpeakText()` | String 或 nil | 最近宿主记录的朗读内容；不自动收集隐私 |
| `service.isSpeaking()` | boolean | TTS 正在发声状态，见 [service](service.md) |
| `service.stop()` / `allStop()` / `cancelAll()` | void | 不同停止范围；会影响用户其他读屏操作，不能随意全局停止。详见 [点击流程](click-flow.md) |
| `service.beep()` / `vibrate()` / `vibrate(int)` | void | 解说提示音/震动，int 由宿主按震动强度处理，不应假定等于毫秒 |
| `service.play(name)` | void | 按音效名称播放，使用设备实际音效名；如未确认不编造名称 |
| `service.showToast(text)` / `sendMsg(text)` | void | 宿主反馈/调试提示；不保证是明确 TTS，重要提示可用 speak |

## 调用现成功能、插件和指令

| 调用 | 返回 | 说明 |
|---|---|---|
| `service.execute(name)` / `execute(name,node)` | boolean | 按内置动作名称执行；使用本机语言和真实动作名，不代表异步业务完成 |
| `service.postExecute(ms,name,node)` | void | 延时发起 execute，过时的 node 可能失效 |
| `service.postExecute(ms,name,node,callback)` | void | callback(ok, menu, node)，ok 为 execute 返回值，不是后续页面完成 |
| `service.plugin(name,node)` | Object | 执行已安装插件，返回项目入口值或宿主分支结果；未找到可为 nil |
| `service.cmd(name)` | Object | 执行已保存普通指令，不是 Lua 函数名；注意 [指令版本边界](../commands.md) |
| `service.tool(name)` | boolean | 发起独立工具页面，非工具完成结果 |
| `service.plugin(dir,name,node)` / `cmd(dir,name)` / `tool(dir,name)` | Object/boolean | 从指定解说资源目录执行的重载；不接受任意网络输入路径，优先正常安装的无 dir 版本 |
| `service.doCmd(path)` | Object | 指令转换器入口，可能接收文件路径或转换器支持的文本；普通用户优先 service.cmd，不执行不可信正文 |

内置动作名见 [builtins](builtins.md)。不要让项目直接或间接调用自身。手势绑定和语音触发须按实际项目名称处理。

多步自动化优先阅读 [点击引擎](../click/README.md)。`cancelAll()` 不取消循环执行器的全局列表，`cancelAll(true)` 才同时取消它；两者都影响全局，不用于默认项目清理。
