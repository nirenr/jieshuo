# 内置动作名称参考

`service.execute(name[,node])` 接收实际本机语言下的动作名称。普通指令的 `%动作名` 及手势绑定也要匹配实际名称。枚举标识仅用于查询，不是 execute 的字符串参数。以下为本次基线 202 个动作标签映射，不代表每个动作在任意模式可用。

优先使用用户界面已显示的名称，例如“下个焦点”“阅读模式”。设置、电话、剪贴板、云同步、截图、锁屏等动作可能改变状态或处理隐私，必须取得用户授权，不能用于绕过限制。true 不是异步完成。见 [动作](actions.md)。本版不推荐直接调用内部 CommandUtil。

完整机器可读 [builtins.json](builtins.json)。

| 简体中文（缺失则标 —） | 默认资源 | 枚举标识（仅查询） |
|---|---|---|
| 开头 | To top | `COMMAND_START` |
| 结尾 | To end | `COMMAND_END` |
| 无操作 | No command | `COMMAND_NOTHING` |
| 延时 | Sleep | `COMMAND_SLEEP` |
| 关闭屏幕 | Lock screen | `COMMAND_OFF_SCREEN` |
| 解锁 | Unlock | `COMMAND_UNLOCK` |
| 锁屏 | Lock device | `COMMAND_LOCK` |
| 手势设置 | Gesture scheme settings | `COMMAND_GESTURE_SETTING` |
| 语音设置 | TTS settings | `COMMAND_VOICE_SETTING` |
| @string/action_setting_title | @string/action_setting_title | `COMMAND_ACTION_SETTING` |
| @string/feed_setting_title | @string/feed_setting_title | `COMMAND_FEEDBACK_SETTING` |
| 帮助反馈 | Help and feedback | `COMMAND_HELP_FEED_SETTING` |
| @string/content_setting_title | @string/content_setting_title | `COMMAND_CONTENT_SETTING` |
| @string/notification_settings_title | @string/notification_settings_title | `COMMAND_NOTIFICATION_SETTING` |
| 左快捷功能 | Left shortcut | `COMMAND_LEFT_SHORTCUT` |
| 右快捷功能 | Right shortcut | `COMMAND_RIGHT_SHORTCUT` |
| 我的位置 | My location | `COMMAND_MY_LOCATION` |
| 我在哪里 | Where am I | `COMMAND_WHERE_I` |
| 当前位置 | Current location | `COMMAND_CURRENT_LOCATION` |
| 验证码 | Get CAPTCHA | `COMMAND_VERIFICATION` |
| 验证码识别 | Recognize CAPTCHA | `COMMAND_VERIFICATION2` |
| 识别验证码 | Identify CAPTCHA | `COMMAND_VERIFICATION3` |
| 手势说明 | Gesture scheme description | `COMMAND_GESTURE_HELP` |
| 手势帮助 | Gesture scheme help | `COMMAND_GESTURE_HELP2` |
| 虚拟屏幕 | Virtual screen | `COMMAND_VIRTUAL_SCREEN` |
| 播放控制 | Playback control | `COMMAND_PLAY_CONTROL` |
| 阅读模式 | Reading mode | `COMMAND_READ_MODE` |
| 逐字解释 | Character by character browsing mode | `COMMAND_VERBATIM_SPEAK` |
| 逐字朗读 | Spell current focus | `COMMAND_VERBATIM_SPEAK2` |
| 上个标题 | Previous heading | `COMMAND_TO_PREVIOUS_SECTION` |
| 下个标题 | Next heading | `COMMAND_TO_NEXT_SECTION` |
| 上个链接 | Previous link | `COMMAND_TO_PREVIOUS_LINK` |
| 下个链接 | Next link | `COMMAND_TO_NEXT_LINK` |
| 上个控件 | Previous control | `COMMAND_TO_PREVIOUS_CONTROL` |
| 下个控件 | Next control | `COMMAND_TO_NEXT_CONTROL` |
| 上个焦点 | Previous focusable element | `COMMAND_TO_PREVIOUS_FOCUS` |
| 下个焦点 | Next focusable element | `COMMAND_TO_NEXT_FOCUS` |
| 上一页 | Previous page | `COMMAND_TO_PREVIOUS_PAGE` |
| 下一页 | Next page | `COMMAND_TO_NEXT_PAGE` |
| 向上滚动 | Scroll back | `COMMAND_TO_PREVIOUS_SCROLL` |
| 向下滚动 | Scroll forward | `COMMAND_TO_NEXT_SCROLL` |
| 减少进度 | Decrease slider value | `COMMAND_TO_PREVIOUS_PROGRESS` |
| 增加进度 | Increase slider value | `COMMAND_TO_NEXT_PROGRESS` |
| 减小音量 | Decrease media volume | `COMMAND_LOWER_VOLUME` |
| 增大音量 | Increase media volume | `COMMAND_RAISE_VOLUME` |
| 现在时间 | Current time | `COMMAND_NOW_TIME` |
| 计时器 | Timer | `COMMAND_TIMER_MODE` |
| 开始计时 | Start timer | `COMMAND_TIMER_START` |
| 快速浏览 | Quick browsing | `COMMAND_QUICK_MODE` |
| 发送日志 | Share logs | `COMMAND_SEND_LOG` |
| 点击 | Click | `COMMAND_CLICK` |
| 长按 | Long press | `COMMAND_LONG_CLICK` |
| 辅助功能 | Accessibility settings | `COMMAND_ACCESSIBILITY_SETTINGS` |
| 翻译 | Translation | `COMMAND_TRANS` |
| 退出黑屏 | Disable curtain | `COMMAND_DISABLE_DIM_SCREEN` |
| 黑屏模式 | Enable curtain | `COMMAND_ENABLE_DIM_SCREEN` |
| 调暗屏幕 | Dim the screen | `COMMAND_ENABLE_DIM_SCREEN2` |
| 剪切板 | Clipboard history | `COMMAND_CLIPBOARD` |
| 收藏夹 | Favorites | `COMMAND_FAVORITES` |
| 输入法 | Input | `COMMAND_INPUT_METHOD` |
| 高级菜单 | Recognition menu | `COMMAND_ADVANCED_MENU` |
| 粘贴 | Paste | `COMMAND_PASTE` |
| 复制 | Copy | `COMMAND_COPY` |
| 追加复制 | Append | `COMMAND_APPEND_COPY` |
| 长复制 | List copying | `COMMAND_LONG_COPY` |
| 最近任务 | Recent applications | `COMMAND_TO_RECENTS` |
| 清空 | Clear | `COMMAND_CLEAN` |
| 通知盒子 | Notification box | `COMMAND_NOTIFICATION_BOX` |
| 抬手激活 | Lift to activate | `COMMAND_UP_TAP` |
| 点击浏览 | Tapping to move focus mode | `COMMAND_TAP_MODE` |
| 节点浏览 | Node browsing mode | `COMMAND_NODE_MODE` |
| 主屏幕 | Home screen | `COMMAND_TO_HOME` |
| 返回 | Go back | `COMMAND_TO_BACK` |
| 模拟点击 | Direct click | `COMMAND_RAW_CLICK` |
| 模拟长按 | Direct long press | `COMMAND_RAW_LONG_CLICK` |
| 模拟左滑 | Direct swipe left | `COMMAND_RAW_SWIPE_LEFT` |
| 模拟右滑 | Direct swipe right | `COMMAND_RAW_SWIPE_RIGHT` |
| 模拟上滑 | Direct swipe up | `COMMAND_RAW_SWIPE_UP` |
| 模拟下滑 | direct swipe down | `COMMAND_RAW_SWIPE_DOWN` |
| 长文本编辑 | edit current text | `COMMAND_LONG_EDIT` |
| 操作菜单 | Functions menu | `COMMAND_ACTION_MENU` |
| 主菜单 | Main menu | `COMMAND_MAIN_MENU` |
| 逐字浏览 | Character by character browsing mode | `COMMAND_CHAR_MODE` |
| 自动浏览 | Automatic browsing | `COMMAND_AUTO_NEXT` |
| 自动朗读 | Automatic reading | `COMMAND_AUTO_READ` |
| 拆分浏览 | Granular browsing mode | `COMMAND_SPLIT_MODE` |
| 拆分编辑 | Granular editing mode | `COMMAND_SPLIT_EDIT` |
| 全屏朗读 | Read the whole screen | `COMMAND_ALL_SPEAK` |
| 全文浏览 | Full text editing | `COMMAND_ALL_TEXT` |
| 列表浏览 | List browsing | `COMMAND_LIST_MODE` |
| 全文选取 | Full text selection | `COMMAND_ALL_SELECT` |
| 语音助手 | Voice assistant | `COMMAND_VOICE_HELPER` |
| 语音输入 | Voice dictation | `COMMAND_VOICE_INPUT` |
| 扩展插件 | Extensions | `COMMAND_PLUGIN` |
| 扩展工具 | Tools | `COMMAND_TOOL` |
| 图片识别 | Recognize image | `COMMAND_OCR` |
| 文字识别 | Recognize text on the current screen | `COMMAND_OCR_TEXT` |
| 程序设置 | Screen reader settings | `COMMAND_MAIN_SETTING` |
| 解说相机 | Jieshuo Camera | `COMMAND_CAMERA` |
| 暂停触摸浏览 | Suspend browse by touch | `COMMAND_DISABLE_TOUCH` |
| 暂停语音反馈 | Suspend speech feedback and browse by touch | `COMMAND_DISABLE_FEEDBACK` |
| 打开通知栏 | Notification bar | `COMMAND_TO_NOTIFICATIONS` |
| 通知栏 | Notification shade | `COMMAND_NOTIFICATIONS` |
| 电池电量 | Battery level | `COMMAND_BATTERY_LEVEL` |
| 电量 | Current battery level | `COMMAND_BATTERY` |
| 快捷菜单 | Current per-app gestures menu | `COMMAND_QUICK_MENU` |
| 编辑手势 | Edit current Per-App gesture scheme | `COMMAND_GESTURES_EDIT` |
| 高级设置 | Advanced settings | `COMMAND_ADVANCED_SETTING` |
| 资源管理 | Resource manager | `COMMAND_MANAGER_SETTING` |
| 全文朗读 | Read everything | `COMMAND_ALL_SPEAK2` |
| 强力模式 | Enhanced detailed focusing mode | `COMMAND_SUPPER_MODE` |
| 虚拟导航 | Virtual navigation | `COMMAND_VIRTUAL_NAVI` |
| 焦点识别 | Recognize text of the current focused element | `COMMAND_OCR_FOCUS` |
| 指点模式 | Passthrough mode | `COMMAND_RAW_TAP` |
| 向上浏览 | Backwards automatic browsing | `COMMAND_AUTO_PREVIOUS` |
| 操作 | Actions | `COMMAND_ACTON` |
| 链接 | Open an URL | `COMMAND_LINKS` |
| 截屏 | Take a screenshot | `COMMAND_TAKE_SCREENSHOT` |
| 控制中心 | Quick settings | `COMMAND_QUICK_SETTINGS` |
| 关机菜单 | Power menu | `COMMAND_POWER_DIALOG` |
| 关屏 | Screen lock | `COMMAND_OFF_SCREEN_2` |
| 模拟双击 | [Double tap] | `COMMAND_RAW_DOUBLE_TAP` |
| 上个导航项目 | Previous element of the specified type | `COMMAND_TO_PREVIOUS_GRANULARITY_ITEM` |
| 下个导航项目 | Next element of the specified type | `COMMAND_TO_NEXT_GRANULARITY_ITEM` |
| 上个导航类型 | Previous navigation type | `COMMAND_TO_PREVIOUS_GRANULARITY` |
| 下个导航类型 | Next navigation type | `COMMAND_TO_NEXT_GRANULARITY` |
| 选择导航类型 | Select navigation type | `COMMAND_SELECT_GRANULARITY_MODE` |
| 程序 | Application | `COMMAND_APP` |
| 分屏 | Split screen view | `COMMAND_TO_SPLIT_SCREEN` |
| 下个字符 | Next character | `COMMAND_TO_NEXT_CHAR` |
| 上个字符 | Previous character | `COMMAND_TO_PREVIOUS_CHAR` |
| 下个字词 | Next word | `COMMAND_TO_NEXT_WORD` |
| 上个字词 | Previous word | `COMMAND_TO_PREVIOUS_WORD` |
| 下个句子 | Next sentence | `COMMAND_TO_NEXT_ROW` |
| 上个句子 | Previous sentence | `COMMAND_TO_PREVIOUS_ROW` |
| 下个段落 | Next paragraph | `COMMAND_TO_NEXT_PARAGRAPH` |
| 上个段落 | Previous paragraph | `COMMAND_TO_PREVIOUS_PARAGRAPH` |
| 播放暂停 | Play or pause | `COMMAND_TO_HEAD_SET_KEY` |
| 编辑词典 | Edit dictionary | `COMMAND_EDIT_DICT` |
| 切换语音库 | Switch the currently used TTS engine | `COMMAND_TOGGLE_TTS_ENGINE` |
| 当前亮度 | Speak current lighting | `COMMAND_SPEAK_LIGHT` |
| 添加内容黑名单 | Add content blacklist | `COMMAND_ADD_CONTENT_BLACKLIST` |
| 上一曲 | Previous media | `COMMAND_MEDIA_PREVIOUS` |
| 下一曲 | Next media | `COMMAND_MEDIA_NEXT` |
| 上个窗口 | Previous screen area | `COMMAND_PREVIOUS_WINDOW` |
| 下个窗口 | Next screen area | `COMMAND_NEXT_WINDOW` |
| 节点详情 | Properties of the currently focused node | `COMMAND_SHOW_NODEINFO` |
| 情景模式 | Profiles | `COMMAND_SET_PROFILES` |
| 选择语音库 | Select TTS engine | `COMMAND_SET_TTS_ENGINE` |
| 网络信息 | Speak network information | `COMMAND_SPEAK_NET` |
| 时间电量 | Speak time and battery level | `COMMAND_SPEAK_TIME` |
| 自动OCR识别 | Automatically use OCR | `COMMAND_AUTO_OCR` |
| 暂停快捷键 | Disable hotkeys | `COMMAND_DISABLED_HOTKEY` |
| 防误触模式 | Lock touch | `COMMAND_FALSE_TOUCH_PREVENTION` |
| 暂停副语音合成 | Suspend secondary TTS engine | `COMMAND_DISABLE_ASYNC_TTS` |
| 暂停主语音合成 | Suspend main TTS engine | `COMMAND_DISABLE_MAIN_TTS` |
| 开始记录日志 | Enable logging | `COMMAND_START_LOG` |
| 朗读字幕 | Recognize subtitles | `COMMAND_RECOGNITION_CAPTION` |
| 自动翻译 | Automatic translation | `COMMAND_AUTO_TRANS` |
| 表格识别 | Identify form | `COMMAND_VIRTUAL_TABLE` |
| 听筒模式 | Earpiece mode | `COMMAND_INCALL_MODE` |
| 编辑焦点别名 | Edit node alias | `COMMAND_EDIT_NODE_NAME` |
| 暂停计时 | Pause timer | `COMMAND_PAUSE_TIMER` |
| 选择输入法 | Change input method | `COMMAND_SHOW_INPUT_METHOD_PICKER` |
| 增大读屏音量 | Increase accessibility volume | `COMMAND_RAISE_SCR_VOLUME` |
| 减小读屏音量 | Decrease accessibility volume | `COMMAND_LOWER_SCR_VOLUME` |
| 加快语速 | Increase speech rate | `COMMAND_SPEED_TO_FAST` |
| 减慢语速 | Decrease speech rate | `COMMAND_SPEED_TO_SLOW` |
| 朗读全部通知 | Read all notifications | `COMMAND_SPEAK_ALL_NOTIFICATION` |
| 从云剪切板粘贴 | Paste from cloud clipboard | `COMMAND_PASTE_FROM_CLOUD` |
| 复制到云剪切板 | Copy to cloud clipboard | `COMMAND_COPY_TO_CLOUD` |
| 左滑翻页 | Direct scroll left | `COMMAND_RAW_LEFT_SWIPE` |
| 右滑翻页 | Direct scroll right | `COMMAND_RAW_RIGHT_SWIPE` |
| 上滑翻页 | Direct scroll up | `COMMAND_RAW_UP_SWIPE` |
| 下滑翻页 | Direct scroll down | `COMMAND_RAW_DOWN_SWIPE` |
| 暂停边缘手势 | Suspend edge gestures | `COMMAND_DISABLE_EDGE_GESTURE` |
| 快进 | Fast forward | `COMMAND_MEDIA_FAST_FORWARD` |
| 快退 | Rewind | `COMMAND_MEDIA_REWIND` |
| 选择模式 | Selection mode | `COMMAND_SELECTION_MODE` |
| 解说-浏览器 | Jieshuo web browser | `COMMAND_WEB_ACTIVITY` |
| 解说-编辑器 | Jieshuo text editor | `COMMAND_EDIT_ACTIVITY` |
| 图片描述 | Describe currently focused item | `COMMAND_IMAGE_TO_TEXT` |
| 图片描述全屏 | Describe entire screen | `COMMAND_IMAGE_TO_TEXT2` |
| 图像理解 | Detailed description of focused item | `COMMAND_PICTURE_DESCRIPTION` |
| 图像理解全屏 | Detailed description of entire screen | `COMMAND_PICTURE_DESCRIPTION2` |
| 自动朗读消息 | Automatically read chat messages | `COMMAND_AUTO_LIST_SPEAK` |
| 自动朗读消息记录 | Automatic chat messages history | `COMMAND_AUTO_LIST_SPEAK_HISTORY` |
| 接听电话 | Answer call | `COMMAND_ACCEPT_CALL` |
| 挂断电话 | End call | `COMMAND_END_CALL` |
| 暂停无障碍音量 | Suspend the use of accessibility volume | `COMMAND_PAUSE_A11Y_VOLUME` |
| 点击按住 | Long press and hold | `COMMAND_LONG_HOLD` |
| 图标识别 | Recognize the focused icon | `COMMAND_RECOGNITION_ICON` |
| 对话记录 | Chat history | `COMMAND_CHAT_HISTORY` |
| 语音询问 | Inquire by voice about current focus | `COMMAND_VOICE_PICTURE_DESCRIPTION` |
| 语音询问全屏 | Inquire by Voice About the Entire Screen | `COMMAND_VOICE_PICTURE_DESCRIPTION2` |
| 视频描述 | Video description | `COMMAND_VIDEO_DESCRIPTION` |
| 全部节点 | Show all nodes | `COMMAND_ALL_NODE` |
| 焦点菜单 | Focus menu | `COMMAND_NODE_MENU` |
| 焦点截屏 | Take a screenshot of current focus | `COMMAND_TAKE_SCREENSHOT2` |
| 听写模式 | continuous voice dictation | `COMMAND_VOICE_INPUT_MODE` |
| 暂停读屏手势 | Suspend screen reader gestures | `COMMAND_PAUSE_GESTURE` |
| 网格模式 | Screen Grid mode | `COMMAND_GRID_MODE` |
