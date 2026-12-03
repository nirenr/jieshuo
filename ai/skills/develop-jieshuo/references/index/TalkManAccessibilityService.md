# TalkManAccessibilityService — 公开声明索引

Java 全名：`com.nirenr.talkman.TalkManAccessibilityService`。共 907 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `isTatansIme()` | `boolean` | 仅声明 |
| `getSystemService(@NonNull String name)` | `Object` | 仅声明 |
| `isWindowStateChanged()` | `boolean` | 仅声明 |
| `getLastSetFocusViewTime()` | `long` | 仅声明 |
| `setUseRawTap(boolean use)` | `void` | 仅声明 |
| `isUseRawTap()` | `boolean` | 仅声明 |
| `setUseRawClick(boolean useRawClick)` | `void` | 仅声明 |
| `isUseRawClick()` | `boolean` | 仅声明 |
| `getGesturePackage()` | `String` | [关联参考](../api/service.md) |
| `setNotificationInTouchNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setNotificationInCallNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setNotificationInAutoReadNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setNotificationInInterruptionFilterNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setNotificationInMediaAppPlayingNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setNotificationInTimerModeNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `swipe(AccessibilityNodeInfo button, int x, int y, int t)` | `boolean` | [关联参考](../api/actions.md) |
| `focusHtml()` | `void` | 仅声明 |
| `setUseKeepType(boolean newValue)` | `void` | 仅声明 |
| `isUseKeepType()` | `boolean` | 仅声明 |
| `setUseMultiTouchMode(boolean b)` | `void` | 仅声明 |
| `getTextMove()` | `TextMove` | 仅声明 |
| `checkAction(AccessibilityNodeInfo node, AccessibilityNodeInfo.AccessibilityAction action)` | `boolean` | 仅声明 |
| `hasChildNodeInfoText(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `hasChildNodeInfoText(AccessibilityNodeInfo source, boolean isList)` | `boolean` | 仅声明 |
| `hasChildNodeInfoTextAux(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `setTouchExplorationMode(boolean mode)` | `boolean` | 仅声明 |
| `isUseAccessibilityVolume()` | `boolean` | 仅声明 |
| `isUseAsyncAccessibilityVolume()` | `boolean` | 仅声明 |
| `setUseAccessibilityVolume(boolean use)` | `void` | 仅声明 |
| `setAccessibilityVolume(boolean use)` | `boolean` | 仅声明 |
| `isAccessibilityVolume()` | `boolean` | 仅声明 |
| `isUseAccessibilityVolumeFix()` | `boolean` | 仅声明 |
| `setUseAccessibilityVolumeFix(boolean use)` | `void` | 仅声明 |
| `startReadMode()` | `boolean` | 仅声明 |
| `nodeChangedListManager()` | `void` | 仅声明 |
| `addNodeChangedList(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `unlock()` | `void` | 仅声明 |
| `lock()` | `void` | 仅声明 |
| `isLock()` | `boolean` | 仅声明 |
| `isTimerMode()` | `boolean` | 仅声明 |
| `asyncTrans(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `setUseSpeakKey(boolean use)` | `void` | 仅声明 |
| `setAutoSpeakApps(Set<String> newValue)` | `void` | 仅声明 |
| `loadAutoSpeakBlacklist(String text)` | `void` | 仅声明 |
| `setUseTouchStop(boolean b)` | `void` | 仅声明 |
| `setUseLoopMoveSpace(boolean b)` | `void` | 仅声明 |
| `isUseLoopMoveSpace()` | `boolean` | 仅声明 |
| `isUseViewTypeMoveMode()` | `boolean` | 仅声明 |
| `setUseViewTypeMoveMode(boolean b)` | `void` | 仅声明 |
| `setUseMoreNode(boolean b)` | `void` | 仅声明 |
| `isUseMoreNode()` | `boolean` | 仅声明 |
| `editDict(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `getAllTextSplitList(AccessibilityNodeInfo node)` | `ArrayList<String>` | [关联参考](../api/service.md) |
| `isUseAlarm()` | `boolean` | 仅声明 |
| `setUseListItemIndexRealTime(boolean bool)` | `void` | 仅声明 |
| `setUseCustomDictRegex(boolean bool)` | `void` | 仅声明 |
| `setProfiles()` | `void` | 仅声明 |
| `setProfiles(String p)` | `void` | 仅声明 |
| `setTtsPitch(int newValue)` | `void` | 仅声明 |
| `setAsyncTTSSpeed(int value)` | `void` | 仅声明 |
| `setAsyncTTSVolume(float v)` | `void` | 仅声明 |
| `setAsyncAudioFocus(boolean b)` | `void` | 仅声明 |
| `isAsyncUseProixmitySensor()` | `boolean` | 仅声明 |
| `setAsyncUseProixmitySensor(boolean b)` | `void` | 仅声明 |
| `setAsyncUseTouchStop(boolean b)` | `void` | 仅声明 |
| `setAsyncUseWakeLock(boolean b)` | `void` | 仅声明 |
| `setAsyncTtsPitch(int i)` | `void` | 仅声明 |
| `setTtsScale(float v)` | `void` | 仅声明 |
| `getTtsScale()` | `float` | 仅声明 |
| `setAsyncTtsScale(float v)` | `void` | 仅声明 |
| `setAsyncUseAccessibilityVolume(boolean b)` | `void` | 仅声明 |
| `asyncStop()` | `void` | 仅声明 |
| `setUseNavigationGesture(boolean newValue)` | `void` | 仅声明 |
| `isUseNavigationGesture()` | `boolean` | 仅声明 |
| `setNavigationGestureWidth(int width)` | `void` | 仅声明 |
| `getNavigationGestureWidth()` | `int` | 仅声明 |
| `setUseScrollListKeepPosition(boolean newValue)` | `void` | 仅声明 |
| `getLastEdittext()` | `AccessibilityNodeInfo` | 仅声明 |
| `getRawNodeInfoText3(AccessibilityNodeInfo node)` | `String` | [关联参考](../api/service.md) |
| `setUseNewWebMove(boolean newValue)` | `void` | 仅声明 |
| `isUseNewWebMove()` | `boolean` | 仅声明 |
| `setFalseTouchPreventionEnabled(boolean b)` | `void` | 仅声明 |
| `setFalseTouchPrevention(boolean b)` | `void` | 仅声明 |
| `isUseProximityFalseTouchPrevention()` | `boolean` | 仅声明 |
| `setUseProximityFalseTouchPrevention(boolean newValue)` | `void` | 仅声明 |
| `setUseProximityFalseTouchPreventionOnlyLock(boolean b)` | `void` | 仅声明 |
| `setAutoShowVirtualScreen()` | `void` | 仅声明 |
| `startDebug(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `stopDebug()` | `void` | 仅声明 |
| `setUseCustomSpeakClear(boolean b)` | `void` | 仅声明 |
| `setUseCustomSpeakSymbolNumber(boolean b)` | `void` | 仅声明 |
| `setUseEmojiSpeakClear(boolean b)` | `void` | 仅声明 |
| `setIncallMode()` | `void` | 仅声明 |
| `setIncallMode(boolean b)` | `void` | 仅声明 |
| `isIncallMode()` | `boolean` | 仅声明 |
| `setUseNoBluetooth(boolean newValue)` | `void` | 仅声明 |
| `editNodeName(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `setUseCustomNodeName(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodNoTouch(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodDoubleTap(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakKey(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakWord(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakCandidate(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakCommit(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakPassword(boolean b)` | `void` | 仅声明 |
| `setUseInputMethodSpeakCommitSpace(boolean b)` | `void` | 仅声明 |
| `setTTSSpeed(boolean add)` | `void` | 仅声明 |
| `setUseScreenOnSpeakBattery(boolean b)` | `void` | 仅声明 |
| `setUseScreenOnSpeakNotification(boolean b)` | `void` | 仅声明 |
| `setUseFastMode(boolean newValue)` | `void` | 仅声明 |
| `isUseFastMode()` | `boolean` | 仅声明 |
| `speakAllNotification()` | `void` | 仅声明 |
| `isCN()` | `boolean` | 仅声明 |
| `setModeAudio(int i)` | `void` | 仅声明 |
| `setUseGameModeNoSpeak(boolean newValue)` | `void` | 仅声明 |
| `setUseGameModeNoEdge(boolean newValue)` | `void` | 仅声明 |
| `isNear()` | `boolean` | 仅声明 |
| `getWxNode()` | `AccessibilityNodeInfo` | 仅声明 |
| `getWtNode()` | `AccessibilityNodeInfo` | 仅声明 |
| `sendKeyEvent(int keycode)` | `boolean` | 仅声明 |
| `sendKeyEvent(int keycode, int meta)` | `boolean` | 仅声明 |
| `commitText(String text)` | `boolean` | 仅声明 |
| `onSpeak(String text)` | `void` | 仅声明 |
| `onAsyncSpeak(String text)` | `void` | 仅声明 |
| `onSpeak2(String text)` | `void` | 仅声明 |
| `onAsyncSpeak2(String text)` | `void` | 仅声明 |
| `getLastSpeakText()` | `String` | [关联参考](../api/actions.md) |
| `getSelectionText()` | `String` | [关联参考](../api/actions.md) |
| `setUseShowText(boolean b)` | `void` | 仅声明 |
| `setUseWindowTitleChanged(boolean b)` | `void` | 仅声明 |
| `setTouchExplorationModeRunnable(Runnable runnable, long l)` | `void` | 仅声明 |
| `setUseEditHint(boolean b)` | `void` | 仅声明 |
| `setUseSpeakState(boolean b)` | `void` | 仅声明 |
| `setUseNewTextMoveType(boolean b)` | `void` | 仅声明 |
| `isRingMode()` | `boolean` | 仅声明 |
| `setDoubleFlingTime(int i)` | `void` | 仅声明 |
| `isUseScrollListIndex()` | `boolean` | 仅声明 |
| `checkId(AccessibilityNodeInfo node, String s)` | `boolean` | 仅声明 |
| `checkId2(AccessibilityNodeInfo node, String s)` | `boolean` | 仅声明 |
| `editNodeInfo(final AccessibilityNodeInfo mNode)` | `void` | 仅声明 |
| `speakTimer(long sec)` | `boolean` | 仅声明 |
| `speakTimer(long sec, long start, Set<String> cs)` | `boolean` | 仅声明 |
| `getEdgeGestures()` | `EdgeGestures` | 仅声明 |
| `showText2(String s)` | `void` | 仅声明 |
| `setUseImageToText(boolean use)` | `void` | 仅声明 |
| `isUseImageToText()` | `boolean` | 仅声明 |
| `showAllNode()` | `void` | 仅声明 |
| `isUseMoveWindow()` | `boolean` | 仅声明 |
| `setPauseGesture(boolean b)` | `boolean` | 仅声明 |
| `isInGestureDetectionPassthroughRegion(int x, int y)` | `boolean` | 仅声明 |
| `isPauseGesture()` | `boolean` | 仅声明 |
| `reLoadTTS()` | `void` | 仅声明 |
| `isUseAutoViewType()` | `boolean` | 仅声明 |
| `setUseAutoViewType(boolean newValue)` | `void` | 仅声明 |
| `setUseInputMethodNoGesture(boolean useInputMethodNoGesture)` | `void` | 仅声明 |
| `isUseInputMethodNoGesture()` | `boolean` | 仅声明 |
| `showGrid()` | `void` | 仅声明 |
| `static getNavBarHeight(Context context)` | `int` | 仅声明 |
| `getSoundClockTime()` | `long` | 仅声明 |
| `getSoundTickTime()` | `long` | 仅声明 |
| `getSplitContext(String text)` | `List<String>` | 仅声明 |
| `setUseEffectPro(boolean b)` | `void` | 仅声明 |
| `isUseEffectPro()` | `boolean` | 仅声明 |
| `onGestureDetectionStarted()` | `void` | 仅声明 |
| `setPauseGestureDetection(boolean b)` | `void` | 仅声明 |
| `setInEdgeGesture(boolean b)` | `void` | 仅声明 |
| `setNoTouch(boolean b)` | `void` | 仅声明 |
| `getGestureId()` | `int` | [关联参考](../api/service.md) |
| `getGestureId2()` | `int` | [关联参考](../api/service.md) |
| `isUseLeftRight()` | `boolean` | 仅声明 |
| `static getInstance()` | `TalkManAccessibilityService` | 仅声明 |
| `unregisterReceiver(BroadcastReceiver receiver)` | `void` | 仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter)` | `Intent` | 仅声明 |
| `registerReceiver(LuaBroadcastReceiver.OnReceiveListerer ltr, IntentFilter filter)` | `Intent` | 仅声明 |
| `registerReceiver(LuaBroadcastReceiver receiver, IntentFilter filter)` | `Intent` | 仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, int flags)` | `Intent` | 仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, @Nullable String broadcastPermission, @Nullable Handler scheduler)` | `Intent` | 仅声明 |
| `registerReceiver(@Nullable BroadcastReceiver receiver, IntentFilter filter, @Nullable String broadcastPermission, @Nullable Handler scheduler, int flags)` | `Intent` | 仅声明 |
| `pauseTouchMode(long sec)` | `void` | 仅声明 |
| `isTouchMode()` | `boolean` | 仅声明 |
| `isDimmed()` | `boolean` | 仅声明 |
| `sendText(String text)` | `void` | 仅声明 |
| `sendKey(String text)` | `void` | 仅声明 |
| `setGameMode(boolean mode)` | `void` | 仅声明 |
| `setInputMode(boolean mode)` | `void` | 仅声明 |
| `setTouchMode(boolean mode)` | `void` | 仅声明 |
| `isUseNode()` | `boolean` | 仅声明 |
| `setUseNode(boolean newValue)` | `void` | 仅声明 |
| `isSelectionMode()` | `boolean` | [关联参考](../api/service.md) |
| `setSelectionMode(boolean selectionMode)` | `void` | 仅声明 |
| `getHandler()` | `Handler` | [关联参考](../api/service.md) |
| `isVolumeKeyEnabled()` | `boolean` | 仅声明 |
| `setVolumeKeyEnabled(boolean volumeKeyEnabled)` | `void` | 仅声明 |
| `isCharMode()` | `boolean` | [关联参考](../api/service.md) |
| `setCharMode(boolean b)` | `void` | 仅声明 |
| `allStop()` | `void` | [关联参考](../api/actions.md) |
| `isSpeeching()` | `boolean` | [关联参考](../api/service.md) |
| `setSpeeching(boolean speeching)` | `void` | 仅声明 |
| `isSpeaking()` | `boolean` | [关联参考](../api/service.md) |
| `isSpeaking2()` | `boolean` | [关联参考](../api/service.md) |
| `setSpeaking(boolean speaking)` | `void` | 仅声明 |
| `getRecordNode()` | `AccessibilityNodeInfo` | 仅声明 |
| `getLight()` | `float` | 仅声明 |
| `speakLight()` | `void` | 仅声明 |
| `isWakeLock()` | `boolean` | 仅声明 |
| `setWakeLock(boolean wakeLock)` | `void` | 仅声明 |
| `setWakeLock_aux(final boolean wakeLock)` | `void` | 仅声明 |
| `setWakeLock(long wakeLock)` | `void` | 仅声明 |
| `isPartialWakeLock()` | `boolean` | 仅声明 |
| `setPartialWakeLock(boolean wakeLock)` | `void` | 仅声明 |
| `setAcquireWakeLock(boolean wakeLock)` | `void` | 仅声明 |
| `isAutoSpeechEnabled()` | `boolean` | 仅声明 |
| `setAutoSpeechEnabled(boolean autoSpeechEnabled)` | `void` | 仅声明 |
| `isAutoSpeech()` | `boolean` | 仅声明 |
| `setAutoSpeech(boolean autoSpeech)` | `void` | 仅声明 |
| `isTTSEnabled()` | `boolean` | 仅声明 |
| `setTTSEnabled(boolean TTSEnabled)` | `void` | 仅声明 |
| `findFocusView(AccessibilityNodeInfo def)` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `getFocusView()` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `findFocusView()` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `setFocusView(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | 仅声明 |
| `setTextToSpeechListener(final TextToSpeechListener lister)` | `void` | 仅声明 |
| `setSpeechRecognitionListener(final SpeechRecognitionListener lister)` | `void` | 仅声明 |
| `setSpeechRecognitionListener(final SpeechRecognitionListener lister, int flag)` | `void` | 仅声明 |
| `onTTSStart()` | `void` | 仅声明 |
| `onTTSStop()` | `void` | 仅声明 |
| `onTTSEnd()` | `void` | 仅声明 |
| `onTTSStart(int type)` | `void` | 仅声明 |
| `onTTSStop(int type)` | `void` | 仅声明 |
| `onTTSEnd(int type)` | `void` | 仅声明 |
| `onASRStart()` | `void` | 仅声明 |
| `resetStreamVolume()` | `void` | 仅声明 |
| `onASRStop()` | `void` | 仅声明 |
| `onASREnd(String nbest)` | `boolean` | 仅声明 |
| `getStreamVolume()` | `int` | 仅声明 |
| `setStreamVolume(int volume)` | `void` | 仅声明 |
| `setVoiceHelperMediaMuteMode(boolean mode)` | `void` | 仅声明 |
| `isInLongSpeak()` | `boolean` | 仅声明 |
| `lowerVolume()` | `void` | 仅声明 |
| `raiseVolume()` | `void` | 仅声明 |
| `lowerVolume2()` | `void` | 仅声明 |
| `raiseVolume2()` | `void` | 仅声明 |
| `getAudioMode()` | `int` | 仅声明 |
| `getMode()` | `int` | 仅声明 |
| `getRawMode()` | `int` | 仅声明 |
| `onCreate()` | `void` | 仅声明 |
| `getSpeechRecognizer()` | `BaiduSpeechRecognizer` | 仅声明 |
| `create()` | `void` | 仅声明 |
| `checkSelfPermission(String permission)` | `int` | 仅声明 |
| `acceptRingingCall()` | `boolean` | 仅声明 |
| `endRingingCall()` | `boolean` | 仅声明 |
| `acceptCall()` | `boolean` | 仅声明 |
| `endCall()` | `boolean` | 仅声明 |
| `getAlarmInterval()` | `int` | 仅声明 |
| `nextAlarm()` | `void` | 仅声明 |
| `nextTimer()` | `void` | 仅声明 |
| `isUseShowDisabledQuickMenu()` | `boolean` | 仅声明 |
| `setUseShowDisabledQuickMenu(boolean use)` | `void` | 仅声明 |
| `reLoad()` | `void` | 仅声明 |
| `getSharedPreferences(String name, int mode)` | `SharedPreferences` | 仅声明 |
| `isLoad()` | `boolean` | 仅声明 |
| `hasNavigationBar(Context context)` | `boolean` | 仅声明 |
| `static deviceHasNavigationBar()` | `boolean` | 仅声明 |
| `static getFileName(String name, String ext)` | `String` | 仅声明 |
| `loadHotKeyPackage(Set<String> hotKeyPackageList)` | `void` | 仅声明 |
| `loadHotKeyPackage(String hotKeyPackage)` | `void` | 仅声明 |
| `loadHotKey()` | `void` | 仅声明 |
| `setup(String p)` | `void` | 仅声明 |
| `getStatusBarWindowHeight()` | `int` | 仅声明 |
| `getStatusBarHeight()` | `int` | 仅声明 |
| `loadNotificationWhiteList(String text)` | `void` | 仅声明 |
| `loadNotificationBlackList(String text)` | `void` | 仅声明 |
| `loadContentBlacklist(String text)` | `void` | 仅声明 |
| `addContentBlacklist(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `loadSound()` | `void` | 仅声明 |
| `loadSoundPackage(String path)` | `boolean` | 仅声明 |
| `getDurationFromFilePath(String filePath)` | `long` | 仅声明 |
| `checkNetwork()` | `boolean` | 仅声明 |
| `checkNetworkWiFi()` | `boolean` | 仅声明 |
| `keyLock()` | `void` | 仅声明 |
| `isSupperMode()` | `boolean` | 仅声明 |
| `setSupperMode(boolean enable)` | `void` | 仅声明 |
| `setSupperModeAux(boolean enable)` | `void` | 仅声明 |
| `checkTalkback()` | `boolean` | 仅声明 |
| `static getEventCount()` | `int` | 仅声明 |
| `static getEventTime()` | `long` | 仅声明 |
| `static getHoverCount()` | `int` | 仅声明 |
| `static getHoverTime()` | `long` | 仅声明 |
| `static getTouchExpCount()` | `int` | 仅声明 |
| `static getTouchExpTime()` | `long` | 仅声明 |
| `static clearStatInfo()` | `void` | 仅声明 |
| `onAccessibilityEvent(final AccessibilityEvent event)` | `void` | 仅声明 |
| `checkWeixinVer()` | `boolean` | 仅声明 |
| `onScreenOff()` | `void` | 仅声明 |
| `onScreenOn()` | `void` | 仅声明 |
| `onScreenOn2()` | `void` | 仅声明 |
| `isEditMode()` | `boolean` | [关联参考](../api/service.md) |
| `regEvent(String name, LuaFunction function)` | `void` | 仅声明 |
| `getEventFunc(String name)` | `LuaFunction` | 仅声明 |
| `setClearNode(boolean b)` | `void` | 仅声明 |
| `getRootNode(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `getRootInActiveWindow(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `getRootInActiveWindow()` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `addAutoSpeakCache(String text)` | `void` | 仅声明 |
| `showAutoSpeakCache()` | `void` | 仅声明 |
| `setAutoSpeak(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `isAutoSpeak()` | `boolean` | 仅声明 |
| `getAutoSpeakBlacklist()` | `List<String>` | 仅声明 |
| `checkBlackList(String text, List<String> mAutoSpeakBlacklist)` | `boolean` | 仅声明 |
| `stop()` | `void` | [关联参考](../api/actions.md) |
| `getClickList(AccessibilityNodeInfo node)` | `ArrayList<String>` | 仅声明 |
| `setUsePagerScroll(boolean use)` | `void` | 仅声明 |
| `setUseMoveWindow(boolean use)` | `void` | 仅声明 |
| `setUseSupperFilter(boolean use)` | `void` | 仅声明 |
| `setUseUpLongQuickMenu(boolean use)` | `void` | 仅声明 |
| `isUseEdgeGesture()` | `boolean` | 仅声明 |
| `setUseEdgeGesture(boolean use)` | `void` | 仅声明 |
| `setEdgeGesture(boolean use)` | `void` | 仅声明 |
| `setUseBottomMenuEdgeGesture(boolean use)` | `void` | 仅声明 |
| `getTTS()` | `AutoTTS` | 仅声明 |
| `setUseRingtoneVolume(boolean use)` | `void` | 仅声明 |
| `toClick(int x, int y)` | `boolean` | [关联参考](../api/actions.md) |
| `isRawClick()` | `boolean` | 仅声明 |
| `toRawClick(int x, int y)` | `boolean` | 仅声明 |
| `click(Point p)` | `boolean` | [关联参考](../api/actions.md) |
| `ocrClick(String[] b)` | `void` | 仅声明 |
| `rawClick(int[] p)` | `void` | 仅声明 |
| `click(int x, int y)` | `boolean` | [关联参考](../api/actions.md) |
| `longClick(Point p)` | `boolean` | [关联参考](../api/actions.md) |
| `longClick(int x, int y)` | `boolean` | [关联参考](../api/actions.md) |
| `press(Point p, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `press(int x, int y, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `tap(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(Point p1, Point p2, int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(final int x1, final int y1, final int x2, final int y2, final int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `doubleSwipe(double x1, double y1, double x2, double y2, int d)` | `boolean` | 仅声明 |
| `doubleSwipe(final int x1, final int y1, final int x2, final int y2, final int delay)` | `boolean` | 仅声明 |
| `swipe(final int x1, final int y1, final int x2, final int y2, final int delay, int loop)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(final int x1, final int y1, final int x2, final int y2, final int delay, int loop, String app)` | `boolean` | [关联参考](../api/actions.md) |
| `left(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `right(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `up(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `down(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `leftPage()` | `boolean` | 仅声明 |
| `rightPage()` | `boolean` | 仅声明 |
| `upPage()` | `boolean` | 仅声明 |
| `downPage()` | `boolean` | 仅声明 |
| `longClick(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/actions.md) |
| `click2(AccessibilityNodeInfo nodeInfo)` | `void` | [关联参考](../api/actions.md) |
| `select(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `click3(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `click(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/actions.md) |
| `longHold(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `doubleClick(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `rawDoubleClick(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `press(AccessibilityNodeInfo nodeInfo, int t)` | `boolean` | [关联参考](../api/actions.md) |
| `toClick(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/actions.md) |
| `toClick1(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `toClick2(AccessibilityNodeInfo nodeInfo)` | `void` | 仅声明 |
| `toClick3(AccessibilityNodeInfo nodeInfo)` | `void` | 仅声明 |
| `toClick4(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `toClick5(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `toClick6(AccessibilityNodeInfo nodeInfo)` | `void` | [关联参考](../api/actions.md) |
| `toLongClick(AccessibilityNodeInfo nodeInfo)` | `void` | 仅声明 |
| `isTouch()` | `boolean` | 仅声明 |
| `setTouchIdx(int i)` | `void` | 仅声明 |
| `canAddLabel(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `getLastScrollIndex()` | `int` | 仅声明 |
| `onIncall(AccessibilityEvent event)` | `void` | 仅声明 |
| `focusSound(AccessibilityNodeInfo nodeInfo)` | `void` | 仅声明 |
| `clearAccessibilityFocus(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/node.md) |
| `reAccessibilityFocus(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `accessibilityFocus(final AccessibilityNodeInfo nodeInfo, final boolean isStart)` | `boolean` | [关联参考](../api/node.md) |
| `accessibilityFocus(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/node.md) |
| `showOnScreen(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `showOnScreen2(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `checkBound4(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `accessibilityFocus2(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `setAccessibilityFocus(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/node.md) |
| `setAccessibilityFocus2(AccessibilityNodeInfo nodeInfo)` | `boolean` | 仅声明 |
| `isSeekBar(AccessibilityNodeInfo nodeInfo)` | `boolean` | [关联参考](../api/node.md) |
| `findCheckView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `getSelectionEnd()` | `int` | [关联参考](../api/actions.md) |
| `getSelectionStart()` | `int` | [关联参考](../api/actions.md) |
| `onNotificationBar(Notification not)` | `boolean` | 仅声明 |
| `getAppName(Notification not)` | `String` | [关联参考](../api/service.md) |
| `static addNotificationMap(String appName, String text, PendingIntent pt)` | `void` | 仅声明 |
| `isInterruptionFilter()` | `boolean` | 仅声明 |
| `isMediaAppPlaying()` | `boolean` | 仅声明 |
| `onToast(AccessibilityEvent event)` | `void` | 仅声明 |
| `beep()` | `void` | [关联参考](../api/actions.md) |
| `vibrate()` | `void` | [关联参考](../api/actions.md) |
| `vibrate_aux()` | `void` | 仅声明 |
| `vibrate(boolean bool)` | `void` | [关联参考](../api/actions.md) |
| `vibrate(final int vibrateIntensity)` | `void` | [关联参考](../api/actions.md) |
| `playSoundGestureBegin()` | `void` | 仅声明 |
| `playSoundGestureEnd()` | `void` | 仅声明 |
| `playSoundTick()` | `void` | 仅声明 |
| `playSoundScroll()` | `void` | 仅声明 |
| `playSoundActionItem()` | `void` | 仅声明 |
| `playSoundScroll(float f)` | `void` | 仅声明 |
| `playSoundTick(int loop)` | `void` | 仅声明 |
| `playSoundClock()` | `void` | 仅声明 |
| `playSoundClock(int loop)` | `void` | 仅声明 |
| `playSoundClick()` | `void` | 仅声明 |
| `play(final String name)` | `void` | [关联参考](../api/actions.md) |
| `getAppName(AccessibilityEvent event)` | `String` | [关联参考](../api/service.md) |
| `getAppName(AccessibilityNodeInfo node)` | `String` | [关联参考](../api/service.md) |
| `getAppName()` | `String` | [关联参考](../api/service.md) |
| `getAppNameAndVer(String pkg)` | `String` | 仅声明 |
| `getAppName(String pkg)` | `String` | [关联参考](../api/service.md) |
| `isEditView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isListView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isListView(AccessibilityEvent source)` | `boolean` | [关联参考](../api/node.md) |
| `isScrollView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isListView2(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `findListView(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `isInListView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isInHome(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `isInWebView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isInWebView2(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `isInScrollView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `getListView2(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `getListView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `getWebScrollView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `getListViewItem(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `isClickable(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `isAccessibilityFocusable(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `checkParent(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `checkParent(AccessibilityEvent event, AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `checkNumber(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkGoogleNumber(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkSamsungNumber(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkNode(AccessibilityEvent event, AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkBound3(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkOneNode(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `checkNode(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `isNoneFocusView(AccessibilityNodeInfo parent)` | `boolean` | 仅声明 |
| `noneFocus(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `noneFocusView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `checkClassName(AccessibilityNodeInfo node, String name)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityNodeInfo node, String name)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityNodeInfo node, String name, String name2)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityEvent node, String name)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityEvent node, String name, String name2)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityEvent node, String[] name)` | `boolean` | 仅声明 |
| `checkPackageName(AccessibilityNodeInfo node, String... name)` | `boolean` | 仅声明 |
| `checkBound2(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `hasChildNodeInfoClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `hasChildNodeInfoAllClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `hasChildNodeInfoNoneClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `nodeInfoEquals(AccessibilityNodeInfo node1, AccessibilityNodeInfo node2)` | `boolean` | 仅声明 |
| `onHoverEnter(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `getRootNodeInfo()` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `speakSourceText(AccessibilityEvent event, AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `getSpeakSourceText(AccessibilityEvent event, AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getRawSpeakSourceText(AccessibilityEvent event, AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `isWebView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `getNodeInfoResId(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getCloudNodeInfoLabel(final String appName, final String id)` | `void` | 仅声明 |
| `setCloudNodeInfoLabel(final String appName, final String id, final String label)` | `void` | 仅声明 |
| `getIndexLabel(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getViewIdResourceName(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/node.md) |
| `getNodeInfoLabel(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/service.md) |
| `getNodeInfoLabelExt(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getNodeIndexId(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `setNodeLabel(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `setNodeLabel(AccessibilityNodeInfo source, String label, boolean isCloud)` | `boolean` | 仅声明 |
| `setNodeLabel(String packageName, String viewId, String label, boolean isCloud)` | `boolean` | 仅声明 |
| `getEventText(AccessibilityEvent event)` | `String` | 仅声明 |
| `getText(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/service.md) |
| `getText3(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getSourceText(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getText4(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getRawNodeInfoText2(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getNodeInfoText(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/service.md) |
| `splitRow(String ss)` | `ArrayList<String>` | 仅声明 |
| `splitRow2(String ss)` | `ArrayList<String>` | 仅声明 |
| `splitRow3(String ss)` | `ArrayList<String>` | 仅声明 |
| `getRawNodeInfoText(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/service.md) |
| `hasNodeInfoText(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `getNodeInfoText(StringBuilder buf, AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/service.md) |
| `getRawNodeInfoText(StringBuilder buf, AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/service.md) |
| `getHintText(AccessibilityNodeInfo mInfo)` | `CharSequence` | 仅声明 |
| `getViewName2(StringBuilder buf, AccessibilityNodeInfo source, boolean hasText)` | `boolean` | 仅声明 |
| `getRoleDescription(StringBuilder buf, AccessibilityNodeInfo mInfo)` | `boolean` | 仅声明 |
| `getRoleDescription(AccessibilityNodeInfo mInfo)` | `CharSequence` | 仅声明 |
| `getViewName(StringBuilder buf, AccessibilityNodeInfo source, boolean hasText)` | `boolean` | 仅声明 |
| `isInputWindowOnScreen()` | `boolean` | 仅声明 |
| `isShowInputWindow()` | `boolean` | 仅声明 |
| `getInputWindowNode()` | `AccessibilityNodeInfo` | 仅声明 |
| `isInInputWindow(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `getWindows()` | `List<AccessibilityWindowInfo>` | 仅声明 |
| `getInputMethodManager()` | `InputMethodManager` | 仅声明 |
| `isShowIME()` | `boolean` | 仅声明 |
| `onInterrupt()` | `void` | 仅声明 |
| `static getGestureCount()` | `int` | 仅声明 |
| `static getGestureTime()` | `long` | 仅声明 |
| `onGesture(@NonNull AccessibilityGestureEvent gestureEvent)` | `boolean` | 仅声明 |
| `toMulti()` | `void` | 仅声明 |
| `findView(AccessibilityNodeInfo source, AccessibilityNodeInfo.AccessibilityAction action)` | `AccessibilityNodeInfo` | 仅声明 |
| `toHeadsetHook()` | `void` | 仅声明 |
| `doGestureFile(int gestureId, AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `doBooleanFile(String path, AccessibilityNodeInfo focusView, String arg)` | `boolean` | 仅声明 |
| `doBooleanFile(String path, AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `toStart()` | `boolean` | 仅声明 |
| `toEnd()` | `boolean` | 仅声明 |
| `toListViewStart(final AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `toListViewEnd(final AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `toNextWindow(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `toPreviousWindow(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `toNext()` | `boolean` | [关联参考](../api/service.md) |
| `toPrevious()` | `boolean` | [关联参考](../api/service.md) |
| `toNext(AccessibilityNodeInfo node, boolean child)` | `boolean` | [关联参考](../api/service.md) |
| `toPrevious(AccessibilityNodeInfo node, boolean child)` | `boolean` | [关联参考](../api/service.md) |
| `toChild()` | `void` | 仅声明 |
| `toQuickSettings()` | `void` | 仅声明 |
| `toLockScreen()` | `void` | 仅声明 |
| `toPowerDialog()` | `void` | 仅声明 |
| `toTakeScreenshot()` | `void` | 仅声明 |
| `toTakeScreenshot3()` | `void` | 仅声明 |
| `showAllNode(String path)` | `void` | 仅声明 |
| `toTakeScreenshot(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `toParent()` | `void` | 仅声明 |
| `toBack()` | `void` | [关联参考](../api/service.md) |
| `toHome()` | `void` | [关联参考](../api/service.md) |
| `toSplitScreen()` | `void` | 仅声明 |
| `toRecents()` | `void` | [关联参考](../api/service.md) |
| `toNotifications()` | `void` | [关联参考](../api/service.md) |
| `toClick()` | `void` | [关联参考](../api/actions.md) |
| `toLongClick()` | `void` | 仅声明 |
| `getMessage()` | `AccessibilityNodeInfo` | 仅声明 |
| `getButton1()` | `AccessibilityNodeInfo` | 仅声明 |
| `getButton2()` | `AccessibilityNodeInfo` | 仅声明 |
| `isAutoNext()` | `boolean` | 仅声明 |
| `setAutoNext(boolean autoNext)` | `void` | 仅声明 |
| `isAutoPrevious()` | `boolean` | 仅声明 |
| `setAutoPrevious(boolean autoPrevious)` | `void` | 仅声明 |
| `isAutoRead()` | `boolean` | [关联参考](../api/service.md) |
| `setAutoRead(boolean autoNext)` | `void` | 仅声明 |
| `isAutoReadEnabled()` | `boolean` | [关联参考](../api/service.md) |
| `setAutoReadEnabled(boolean autoNext)` | `void` | 仅声明 |
| `asyncSpeak(String text)` | `void` | [关联参考](../api/actions.md) |
| `asyncSpeak(int type, String text)` | `void` | [关联参考](../api/actions.md) |
| `asyncAppendSpeak(int type, String text)` | `void` | 仅声明 |
| `postSpeak(long time, final String text)` | `void` | [关联参考](../api/actions.md) |
| `appendSpeak(String text)` | `void` | [关联参考](../api/actions.md) |
| `appendSpeak(int t, String text)` | `void` | [关联参考](../api/actions.md) |
| `appendSpeak2(String text)` | `void` | 仅声明 |
| `speak(int id)` | `void` | [关联参考](../api/node.md) |
| `ttsSpeak(String text)` | `void` | [关联参考](../api/actions.md) |
| `speak_aux(final String text)` | `void` | 仅声明 |
| `speak(String text)` | `void` | [关联参考](../api/node.md) |
| `splitSpeak(String text)` | `void` | [关联参考](../api/actions.md) |
| `splitSpeak(String text, boolean slow)` | `void` | [关联参考](../api/actions.md) |
| `rawSpeak(String text)` | `void` | [关联参考](../api/actions.md) |
| `setRawSpeak(boolean b)` | `void` | 仅声明 |
| `startListening()` | `void` | 仅声明 |
| `stopInputting()` | `void` | 仅声明 |
| `startInputting()` | `void` | 仅声明 |
| `startInput()` | `void` | 仅声明 |
| `startInput(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `startInputting(AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `onConfigurationChanged(Configuration newConfig)` | `void` | 仅声明 |
| `getOrientation()` | `int` | 仅声明 |
| `isLandscape()` | `boolean` | [关联参考](../api/service.md) |
| `onDestroy()` | `void` | [关联参考](../api/async.md) |
| `destroy()` | `void` | 仅声明 |
| `bindService(Intent service, ServiceConnection conn, int flags)` | `boolean` | 仅声明 |
| `unbindService(ServiceConnection conn)` | `void` | 仅声明 |
| `print(String tag)` | `void` | 仅声明 |
| `print(String tag, Object arg)` | `void` | 仅声明 |
| `setUseAppTTS(boolean use)` | `void` | 仅声明 |
| `setTtsEngine(String use)` | `void` | 仅声明 |
| `setTtsEngine()` | `void` | 仅声明 |
| `setAsyncTtsEngine()` | `void` | 仅声明 |
| `setUseProixmitySensor(boolean isUseSensor)` | `void` | 仅声明 |
| `isUseProixmitySensor()` | `boolean` | 仅声明 |
| `setUseHotkey(boolean use)` | `void` | 仅声明 |
| `isUseHotkey()` | `boolean` | 仅声明 |
| `toSelect(AccessibilityNodeInfo focusView)` | `void` | 仅声明 |
| `check(String type, AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/node.md) |
| `longCopy()` | `void` | 仅声明 |
| `isLongCopy()` | `boolean` | 仅声明 |
| `setLongCopy(boolean bool)` | `void` | 仅声明 |
| `cancelAll()` | `void` | [关联参考](../api/actions.md) |
| `cancelAll(boolean bool)` | `void` | [关联参考](../api/actions.md) |
| `execute(String menu)` | `boolean` | [关联参考](../api/actions.md) |
| `execute(String menu, final AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/actions.md) |
| `execute_action(AccessibilityNodeInfo node, String cmd)` | `boolean` | 仅声明 |
| `ocrScreen()` | `boolean` | [关联参考](../api/ocr.md) |
| `ocrScreen2()` | `boolean` | [关联参考](../api/ocr.md) |
| `showQuickView(boolean b)` | `void` | 仅声明 |
| `showVirtualScreen()` | `void` | 仅声明 |
| `showVirtualTableScreen()` | `void` | 仅声明 |
| `getPackageName(AccessibilityNodeInfo focusView)` | `String` | [关联参考](../api/service.md) |
| `navigation(String menu)` | `boolean` | 仅声明 |
| `click(double x, double y)` | `void` | [关联参考](../api/actions.md) |
| `press(double x, double y, int d)` | `void` | [关联参考](../api/actions.md) |
| `swipe2(final int x1, final int y1, final int x2, final int y2, final int delay)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe2(double x1, double y1, double x2, double y2, int d)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(double x1, double y1, double x2, double y2, int d)` | `boolean` | [关联参考](../api/actions.md) |
| `swipe(double x1, double y1, double x2, double y2, int d, int l)` | `void` | [关联参考](../api/actions.md) |
| `swipe(double x1, double y1, double x2, double y2, int d, int l, String app)` | `void` | [关联参考](../api/actions.md) |
| `asyncSpeak(int id)` | `void` | [关联参考](../api/actions.md) |
| `findAccessibilityNodeInfo(String s)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByText(String s, int i)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `speakOnScreen()` | `void` | 仅声明 |
| `getMissedCallsCount()` | `int` | 仅声明 |
| `getDefaultDialerPackage()` | `String` | 仅声明 |
| `speakTime()` | `void` | 仅声明 |
| `speakNowTime()` | `void` | 仅声明 |
| `speakNetInfo()` | `void` | 仅声明 |
| `speakTimeInfo()` | `void` | 仅声明 |
| `getBatteryLevel()` | `int` | 仅声明 |
| `isBatteryConnected()` | `boolean` | 仅声明 |
| `getMobileLevel()` | `String` | 仅声明 |
| `getWifiLevel()` | `String` | 仅声明 |
| `tool(String dir, String cmd)` | `boolean` | [关联参考](../api/actions.md) |
| `cmd(String dir, String cmd)` | `Object` | [关联参考](../api/actions.md) |
| `plugin(String dir, String cmd, AccessibilityNodeInfo node)` | `Object` | [关联参考](../api/actions.md) |
| `navigation(String dir, String menu)` | `boolean` | 仅声明 |
| `tool(String cmd)` | `boolean` | [关联参考](../api/actions.md) |
| `cmd(String cmd)` | `Object` | [关联参考](../api/actions.md) |
| `plugin(String cmd, AccessibilityNodeInfo node)` | `Object` | [关联参考](../api/actions.md) |
| `postExecute(long time, final String menu, final AccessibilityNodeInfo node, final LuaFunction callback)` | `void` | [关联参考](../api/actions.md) |
| `postExecute(long time, final String menu, final AccessibilityNodeInfo node)` | `void` | [关联参考](../api/actions.md) |
| `postClick(long time, final LuaTable buttons)` | `void` | [关联参考](../api/click-flow.md) |
| `postClick(long time, final LuaTable buttons, final LuaFunction callback)` | `void` | [关联参考](../api/click-flow.md) |
| `click(LuaTable buttons)` | `boolean` | [关联参考](../api/actions.md) |
| `click(LuaTable buttons, final LuaFunction callback)` | `boolean` | [关联参考](../api/actions.md) |
| `loopClick(long delayMillis, int idx, final LuaTable buttons)` | `LoopClickRunnable` | [关联参考](../api/click-flow.md) |
| `findClick(String[] buttons)` | `boolean` | 仅声明 |
| `findClick(String name)` | `boolean` | 仅声明 |
| `findFocus(String[] buttons)` | `boolean` | 仅声明 |
| `click(String appName, String label, int[] buttons)` | `boolean` | [关联参考](../api/actions.md) |
| `youTu(int type, final AccessibilityNodeInfo node, OcrResult.OCRListener listener)` | `void` | 仅声明 |
| `youTu(int type, OcrResult.OCRListener listener)` | `void` | 仅声明 |
| `big(int type, String q, final AccessibilityNodeInfo node, OcrResult.OCRListener listener)` | `void` | 仅声明 |
| `big(int type, String q, OcrResult.OCRListener listener)` | `void` | 仅声明 |
| `ocrScreen(OcrResult.OCRListener listener)` | `void` | [关联参考](../api/ocr.md) |
| `ocrToLayout2(final BaiduAI.AipTaskCallback callback)` | `void` | 仅声明 |
| `isOcring()` | `boolean` | 仅声明 |
| `ocr3(final Rect rect, OcrResult.OCRListener listener)` | `void` | 仅声明 |
| `ocr(final Rect node, OcrResult.OCRListener listener)` | `void` | [关联参考](../api/ocr.md) |
| `getScreenShot(final Rect rect, final ScreenCaptureListener listener)` | `void` | [关联参考](../api/ocr.md) |
| `getScreenShot2(final ScreenCaptureListener listener)` | `void` | 仅声明 |
| `getScreenShot(final AccessibilityNodeInfo node, final ScreenCaptureListener listener)` | `void` | [关联参考](../api/ocr.md) |
| `setDimmed(boolean b)` | `void` | 仅声明 |
| `setDimmedEnabled(boolean b)` | `void` | 仅声明 |
| `getScreenShot(final ScreenCaptureListener listener)` | `void` | [关联参考](../api/ocr.md) |
| `showNotificationBox()` | `void` | 仅声明 |
| `notificationBox()` | `void` | 仅声明 |
| `toastNotificationBox()` | `void` | 仅声明 |
| `announcementNotificationBox()` | `void` | 仅声明 |
| `windowsNotificationBox()` | `void` | 仅声明 |
| `isUpTap()` | `boolean` | 仅声明 |
| `setUpTap(boolean upTap)` | `void` | 仅声明 |
| `isMenuUpTap()` | `boolean` | 仅声明 |
| `setMenuUpTap(boolean upTap)` | `void` | 仅声明 |
| `setNaviUpTap(boolean useUpTap)` | `void` | 仅声明 |
| `setOnlyNotification(boolean only)` | `void` | 仅声明 |
| `setLongClickTime(int time)` | `void` | 仅声明 |
| `setTimerMode(boolean mode)` | `void` | 仅声明 |
| `setTimerModeAux(boolean mode)` | `void` | 仅声明 |
| `getTimerModePauseTime()` | `long` | 仅声明 |
| `setTimerModePause(boolean mode)` | `void` | 仅声明 |
| `addTimer()` | `boolean` | 仅声明 |
| `addTimer(ArrayList<String> tag)` | `boolean` | 仅声明 |
| `getTimerTags()` | `String[]` | 仅声明 |
| `setUseUpLongClick(boolean use)` | `void` | 仅声明 |
| `setUseOfflineTTS(boolean useOfflineTTS)` | `void` | 仅声明 |
| `getEditText()` | `AccessibilityNodeInfo` | [关联参考](../api/service.md) |
| `getAllEditTextList(AccessibilityNodeInfo node)` | `ArrayList<AccessibilityNodeInfo>` | [关联参考](../api/service.md) |
| `getAllEditTextList()` | `ArrayList<AccessibilityNodeInfo>` | [关联参考](../api/service.md) |
| `getEditText(AccessibilityNodeInfo node, ArrayList<AccessibilityNodeInfo> textList)` | `void` | [关联参考](../api/service.md) |
| `getAllText(int minLength)` | `String` | [关联参考](../api/service.md) |
| `getAllTextList(AccessibilityNodeInfo focus)` | `ArrayList<String>` | [关联参考](../api/service.md) |
| `getAllTextList()` | `ArrayList<String>` | [关联参考](../api/service.md) |
| `getWebAllText(int minLength)` | `String` | [关联参考](../api/service.md) |
| `getWebAllTextList()` | `ArrayList<String>` | [关联参考](../api/service.md) |
| `getAllAppList()` | `ArrayList<String>` | [关联参考](../api/service.md) |
| `asyncGetAllApp()` | `void` | 仅声明 |
| `toPinyin(String text)` | `String` | [关联参考](../api/service.md) |
| `startApp(String appName)` | `boolean` | [关联参考](../api/service.md) |
| `startApp2(String appName)` | `boolean` | [关联参考](../api/service.md) |
| `startAppExtend(String appName)` | `boolean` | 仅声明 |
| `deleteApp(String appName)` | `boolean` | 仅声明 |
| `installApp(String appName)` | `boolean` | 仅声明 |
| `getClipboardList()` | `ArrayList<String>` | [关联参考](../api/actions.md) |
| `toPreviousLine()` | `boolean` | [关联参考](../api/service.md) |
| `toNextLine()` | `boolean` | [关联参考](../api/service.md) |
| `toNextParagraph()` | `boolean` | [关联参考](../api/service.md) |
| `toPreviousParagraph()` | `boolean` | [关联参考](../api/service.md) |
| `toNextRow()` | `boolean` | [关联参考](../api/service.md) |
| `toPreviousRow()` | `boolean` | [关联参考](../api/service.md) |
| `toNextWord()` | `boolean` | [关联参考](../api/service.md) |
| `toPreviousWord()` | `boolean` | [关联参考](../api/service.md) |
| `toNextChar()` | `boolean` | [关联参考](../api/service.md) |
| `toPreviousChar()` | `boolean` | [关联参考](../api/service.md) |
| `toTextStart()` | `boolean` | [关联参考](../api/service.md) |
| `toTextEnd()` | `boolean` | [关联参考](../api/service.md) |
| `setSelection(AccessibilityNodeInfo node, int idx)` | `void` | [关联参考](../api/actions.md) |
| `toNextPage()` | `boolean` | [关联参考](../api/service.md) |
| `toPreviousPage()` | `boolean` | [关联参考](../api/service.md) |
| `scrollForward(final AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/actions.md) |
| `scrollBackward(final AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/actions.md) |
| `scrollForwardFind(final AccessibilityNodeInfo listNode, final AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `scrollForwardFind2(final AccessibilityNodeInfo listNode, final AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `scrollBackwardFind(final AccessibilityNodeInfo listNode, final AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `scrollBackwardFind2(final AccessibilityNodeInfo listNode, final AccessibilityNodeInfo focusView)` | `boolean` | 仅声明 |
| `openActivity(String path)` | `void` | 仅声明 |
| `speakAllText()` | `void` | 仅声明 |
| `speakAllText(AccessibilityNodeInfo focus)` | `void` | 仅声明 |
| `onLockedBootCompleted()` | `void` | 仅声明 |
| `onUnlockedBootCompleted()` | `void` | 仅声明 |
| `setTTSSpeed(int aFloat)` | `void` | 仅声明 |
| `setTTSVolume(float v)` | `void` | 仅声明 |
| `setTTSSpeaker(String newValue)` | `void` | 仅声明 |
| `setUsageHints(boolean newValue)` | `void` | 仅声明 |
| `setSound(boolean newValue)` | `void` | 仅声明 |
| `setVibrate(boolean newValue)` | `void` | 仅声明 |
| `setScreenOffSpeak(boolean newValue)` | `void` | 仅声明 |
| `setUseListIndex(boolean newValue)` | `void` | 仅声明 |
| `openUrl(String jurl)` | `void` | [关联参考](../api/service.md) |
| `setAudioFocus(boolean audioFocus)` | `void` | 仅声明 |
| `setUseLog(boolean use)` | `void` | 仅声明 |
| `isDebug()` | `boolean` | 仅声明 |
| `setNotificationSpeak(boolean notificationSpeak)` | `void` | 仅声明 |
| `setOnScrolledListener(OnScrolledListener listener)` | `void` | 仅声明 |
| `setOnAccessibilityFocusedListener(OnAccessibilityFocusedListener listener)` | `void` | 仅声明 |
| `insert(AccessibilityNodeInfo mEditView, String text)` | `boolean` | [关联参考](../api/actions.md) |
| `pasteText(AccessibilityNodeInfo mEditView, String text)` | `boolean` | 仅声明 |
| `paste(AccessibilityNodeInfo mEditView, CharSequence text)` | `boolean` | [关联参考](../api/actions.md) |
| `paste(AccessibilityNodeInfo mEditView)` | `boolean` | [关联参考](../api/actions.md) |
| `paste()` | `boolean` | [关联参考](../api/actions.md) |
| `paste(CharSequence text)` | `boolean` | [关联参考](../api/actions.md) |
| `clear(AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/actions.md) |
| `addFavorites(String text)` | `boolean` | [关联参考](../api/actions.md) |
| `addClipboard()` | `boolean` | 仅声明 |
| `copy()` | `boolean` | [关联参考](../api/actions.md) |
| `copy(CharSequence t)` | `boolean` | [关联参考](../api/actions.md) |
| `appendCopy()` | `boolean` | [关联参考](../api/actions.md) |
| `appendCopy(CharSequence t)` | `boolean` | [关联参考](../api/actions.md) |
| `insertText(AccessibilityNodeInfo mEditView, String s)` | `boolean` | [关联参考](../api/actions.md) |
| `setText(String s)` | `boolean` | [关联参考](../api/actions.md) |
| `setText(AccessibilityNodeInfo mEditView, String s)` | `boolean` | [关联参考](../api/actions.md) |
| `setUseTouchMode(boolean touchMode)` | `void` | 仅声明 |
| `setUnknownLabel(boolean unknown_label)` | `void` | 仅声明 |
| `setSingleTap(boolean singleTap)` | `void` | 仅声明 |
| `isUpTapEnabled()` | `boolean` | 仅声明 |
| `setUpTapEnabled(boolean upTap)` | `void` | 仅声明 |
| `isAsyncSpeakEnabled()` | `boolean` | 仅声明 |
| `setAsyncSpeakEnabled(boolean enabled)` | `void` | 仅声明 |
| `setSoundVolume(float volume)` | `void` | 仅声明 |
| `setNotificationBarSpeak(boolean enabled)` | `void` | 仅声明 |
| `setNotificationToastSpeak(boolean enabled)` | `void` | 仅声明 |
| `setNotificationAnnouncementSpeak(boolean enabled)` | `void` | 仅声明 |
| `setNotificationBlackList(String blackList)` | `void` | 仅声明 |
| `setNotificationWhiteList(String whiteList)` | `void` | 仅声明 |
| `setNotificationAppNameSpeak(boolean appNameSpeak)` | `void` | 仅声明 |
| `isEnabled()` | `boolean` | [关联参考](../api/service.md) |
| `setEnabled(boolean enabled)` | `void` | 仅声明 |
| `isTapMode()` | `boolean` | 仅声明 |
| `setTapMode(boolean tapMode)` | `void` | 仅声明 |
| `setVibrateIntensity(int intensity)` | `void` | 仅声明 |
| `getVibrateIntensity()` | `int` | 仅声明 |
| `setUseProgress(boolean use)` | `void` | 仅声明 |
| `setUseScrollListIndex(boolean use)` | `void` | 仅声明 |
| `setUseContentChanged(boolean use)` | `void` | 仅声明 |
| `setDoubleFling(boolean doubleFling)` | `void` | 仅声明 |
| `setUseViewName(boolean use)` | `void` | 仅声明 |
| `setUseNodeInfo(boolean use)` | `void` | 仅声明 |
| `setUseContentTreeChanged(boolean use)` | `void` | 仅声明 |
| `loadGesturePackage(String path)` | `boolean` | 仅声明 |
| `loadGesturePackage(Set<String> path)` | `void` | 仅声明 |
| `setUseOCR(boolean use)` | `void` | 仅声明 |
| `isUseOCR()` | `boolean` | 仅声明 |
| `setContentBlacklist(String contentBlacklist)` | `void` | 仅声明 |
| `setUseHeadSetKey(boolean use)` | `void` | 仅声明 |
| `setUseWakeLock(boolean use)` | `void` | 仅声明 |
| `isUseVolumeKeyEnabled()` | `boolean` | 仅声明 |
| `setUseVolumeKeyEnabled(boolean newValue)` | `void` | 仅声明 |
| `init()` | `void` | 仅声明 |
| `setCharModeGesture(boolean charModeGesture)` | `void` | 仅声明 |
| `isCharModeGesture()` | `boolean` | 仅声明 |
| `setNotificationSummary(boolean summary)` | `void` | 仅声明 |
| `setUseImageFilter(boolean use)` | `void` | 仅声明 |
| `getFavoritesList()` | `ArrayList<String>` | [关联参考](../api/actions.md) |
| `getDescriptionFromConfig(String appName)` | `boolean` | 仅声明 |
| `setUseLeftRight(boolean use)` | `void` | 仅声明 |
| `setUseListItemIndex(boolean use)` | `void` | 仅声明 |
| `isUseOldPrevious()` | `boolean` | 仅声明 |
| `setUseOldPrevious(boolean use)` | `void` | 仅声明 |
| `isUseSingleTTS()` | `boolean` | 仅声明 |
| `setUseSingleTTS(boolean use)` | `void` | 仅声明 |
| `isRinging()` | `boolean` | 仅声明 |
| `isUseForeground()` | `boolean` | 仅声明 |
| `setUseForeground(boolean useForeground)` | `void` | 仅声明 |
| `setForeground2(boolean useForeground)` | `void` | 仅声明 |
| `setUseSpeakQqChanged(boolean use)` | `void` | 仅声明 |
| `getNextChapterKeyword()` | `String[]` | 仅声明 |
| `getPreviousChapterKeyword()` | `String[]` | 仅声明 |
| `getLeftButton()` | `String` | 仅声明 |
| `setLeftButton(String button)` | `void` | 仅声明 |
| `getRightButton()` | `String` | 仅声明 |
| `setRightButton(String button)` | `void` | 仅声明 |
| `findAccessibilityNodeInfoByText(String s)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoById(String s)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByPinyin(String s)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `isScreenOn()` | `boolean` | [关联参考](../api/service.md) |
| `setUseAlarm(boolean useAlarm)` | `void` | 仅声明 |
| `hasClickSpan(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `setUseLongClickVoiceInput(boolean use)` | `void` | 仅声明 |
| `setUseLongClickVoiceImage(boolean use)` | `void` | 仅声明 |
| `isVoiceInputAppendMode()` | `boolean` | 仅声明 |
| `setVoiceInputAppendMode(boolean mode)` | `void` | 仅声明 |
| `getTextFormatter()` | `TextFormatter` | 仅声明 |
| `setUseForegroundPro(boolean use)` | `void` | 仅声明 |
| `setUsePowerSave(boolean use)` | `void` | 仅声明 |
| `setSensor(boolean sensor)` | `void` | 仅声明 |
| `setKeepFocusPosition(boolean keep)` | `void` | 仅声明 |
| `setUseAutoFocus(boolean b)` | `void` | 仅声明 |
| `scrollForward(final AccessibilityNodeInfo node, final OnScrolledListener listener)` | `boolean` | [关联参考](../api/actions.md) |
| `scrollBackward(final AccessibilityNodeInfo node, final OnScrolledListener listener)` | `boolean` | [关联参考](../api/actions.md) |
| `isEditable(AccessibilityNodeInfo focusView)` | `boolean` | [关联参考](../api/node.md) |
| `isInCalling()` | `boolean` | 仅声明 |
| `doBooleanFunction(String substring, AccessibilityNodeInfo focus)` | `boolean` | 仅声明 |
| `isQuickView()` | `boolean` | 仅声明 |
| `isQuickView(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `setUseInputMethodGesture(boolean use)` | `void` | 仅声明 |
| `setUseVolumeKeyMoveText(boolean use)` | `void` | 仅声明 |
| `setUseScreenOffSpeak(boolean use)` | `void` | 仅声明 |
| `setUseScreenOnSpeak(boolean use)` | `void` | 仅声明 |
| `isSpeakListViewItem()` | `boolean` | 仅声明 |
| `setSpeakListViewItem(boolean speak)` | `void` | 仅声明 |
| `isUseMoveListViewItem()` | `boolean` | 仅声明 |
| `setUseMoveListViewItem(boolean use)` | `void` | 仅声明 |
| `setUsePinyinSpeak(boolean use)` | `void` | 仅声明 |
| `reCreate()` | `void` | 仅声明 |
| `getUserName()` | `String` | 仅声明 |
| `setUseCloudLabel(boolean use)` | `void` | 仅声明 |
| `isUseCloudLabel()` | `boolean` | 仅声明 |
| `setAlarmInterval(int interval)` | `void` | 仅声明 |
| `setUseSpeakWindowAllChanged(boolean use)` | `void` | 仅声明 |
| `doCmd(String path)` | `Object` | [关联参考](../api/actions.md) |
| `setUseWakeLockPro(boolean use)` | `void` | 仅声明 |
| `setUseTextFormatFirst(boolean useTextFormatFirst)` | `void` | 仅声明 |
| `isUseTextFormatFirst()` | `boolean` | 仅声明 |
| `setUseTextFormatCharNumber(boolean useTextFormatCharNumber)` | `void` | 仅声明 |
| `isUseUseTextFormatCharNumber()` | `boolean` | 仅声明 |
| `setUseSlowSpeed(boolean useSlowSpeed)` | `void` | 仅声明 |
| `isUseSlowSpeed()` | `boolean` | 仅声明 |
| `setTimerInterval(int interval)` | `void` | 仅声明 |
| `getTimerInterval()` | `int` | 仅声明 |
| `getNowTime()` | `long` | 仅声明 |
| `setUseFingerprintGesture(boolean use)` | `void` | 仅声明 |
| `setUnknownIndex(boolean use)` | `void` | 仅声明 |
| `setAlarmStartHour(Integer hour)` | `void` | 仅声明 |
| `setAlarmHours(Set<String> hours)` | `void` | 仅声明 |
| `setAlarmEndHour(Integer hour)` | `void` | 仅声明 |
| `colorClick(final double x1, final double y1, final double x2, final double y2, final int r, final int g, final int b, final int d)` | `void` | 仅声明 |
| `setEdgeGestureWidth(Integer edgeGestureWidth)` | `void` | 仅声明 |
| `setUseSmallFilter(boolean use)` | `void` | 仅声明 |
| `setUseTextFormatCharUpper(boolean use)` | `void` | 仅声明 |
| `isUseTextFormatCharUpper()` | `boolean` | 仅声明 |
| `setUseFloatMenu(final boolean use)` | `void` | 仅声明 |
| `isUseFloatMenu()` | `boolean` | 仅声明 |
| `isAutoTrans()` | `boolean` | 仅声明 |
| `setAutoTrans(boolean autoTrans)` | `void` | 仅声明 |
| `getCustomActions(AccessibilityNodeInfo node)` | `ArrayList<AccessibilityNodeInfo.AccessibilityAction>` | [关联参考](../api/node.md) |
| `getExtActions(AccessibilityNodeInfo node)` | `ArrayList<AccessibilityExtAction>` | 仅声明 |
| `setUseWebMove(boolean use)` | `void` | 仅声明 |
| `isUseWebMove()` | `boolean` | 仅声明 |
| `setUseTextFormatReadWord(boolean use)` | `void` | 仅声明 |
| `isUseTextFormatReadWord()` | `boolean` | 仅声明 |
| `setGameModeList(Set<String> gameModeList)` | `void` | 仅声明 |
| `setNoKeyList(Set<String> noKeyList)` | `void` | 仅声明 |
| `setUseDpadKey(boolean use)` | `void` | 仅声明 |
| `isUseDpadKey()` | `boolean` | 仅声明 |
| `requestPermissions(String permission)` | `void` | 仅声明 |
| `requestPermissions(String[] permission)` | `void` | 仅声明 |
| `getNodeTree()` | `ArrayList<AccessibilityNodeInfo>` | [关联参考](../api/service.md) |
| `isAutoEnabled()` | `boolean` | 仅声明 |
| `nextRun(final String action, final int[] ints)` | `void` | 仅声明 |
| `loadAllTimerRun()` | `void` | 仅声明 |
| `setUseWebViewName(boolean useWebViewName)` | `void` | 仅声明 |
| `setUseCustomDictSpeak(boolean value)` | `void` | 仅声明 |
| `setUseCustomSymbolSpeak(boolean value)` | `void` | 仅声明 |
| `setUseEmojiSpeak(boolean value)` | `void` | 仅声明 |
| `setUseLoopMove(boolean value)` | `void` | 仅声明 |
| `isUseLoopMove()` | `boolean` | 仅声明 |
| `setUseScrollListContent(boolean newValue)` | `void` | 仅声明 |
| `isUseScrollListContent()` | `boolean` | 仅声明 |
| `setUseViewMove(boolean newValue)` | `void` | 仅声明 |
| `isUseViewMove()` | `boolean` | 仅声明 |
| `showNodeInfo(final AccessibilityNodeInfo node)` | `void` | 仅声明 |
| `getNodeIndexId2(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `getIndexLabel2(AccessibilityNodeInfo source)` | `String` | 仅声明 |
| `setUseTwoFingerRotor(boolean enabled)` | `void` | 仅声明 |
| `static getAllDisplays(Context context)` | `List<Display>` | 仅声明 |
| `setUseGestureDetection(boolean b)` | `void` | 仅声明 |
| `setTouchFocusUserIntentTimeout(int t)` | `void` | 仅声明 |
| `setDoubleTapUserIntentTimeout(int t)` | `void` | 仅声明 |
| `setTypingFocusUserIntentTimeout(int t)` | `void` | 仅声明 |
| `setServiceHandlesDoubleTap(boolean b)` | `void` | 仅声明 |
| `setMultiFingerGesturesEnabled(boolean b)` | `void` | 仅声明 |
