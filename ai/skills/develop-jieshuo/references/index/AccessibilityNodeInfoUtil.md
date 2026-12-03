# AccessibilityNodeInfoUtil — 公开声明索引

Java 全名：`com.nirenr.talkman.util.AccessibilityNodeInfoUtil`。共 84 条声明（含构造及重载）。

仅供查询，不是保证可调用的插件 API。关联手册不代表本条重载已核对；内部、设置和生命周期方法不应直接用于生成业务代码。没有 Android 真机验证。

| 声明 | 返回类型 | 标记 |
|---|---|---|
| `static submit(Callable<T> block)` | `T` | 仅声明 |
| `static calculateAsync(Callable<T> block)` | `Future<T>` | 仅声明 |
| `AccessibilityNodeInfoUtil(TalkManAccessibilityService service)` | `constructor` | 仅声明 |
| `static canScrollBackward(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static canScrollForward(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static isVisibleToUser(AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/node.md) |
| `static checkAction(AccessibilityNodeInfo node, AccessibilityNodeInfo.AccessibilityAction action)` | `boolean` | 仅声明 |
| `static isCheckable(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isVisibleInListView(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static getText(AccessibilityNodeInfo source)` | `String` | [关联参考](../api/node.md) |
| `static getSupplementalDescription(AccessibilityNodeInfo node)` | `CharSequence` | 仅声明 |
| `getNodeTree(AccessibilityNodeInfo root)` | `ArrayList<AccessibilityNodeInfo>` | 仅声明 |
| `getAllNode(AccessibilityNodeInfo root)` | `ArrayList<AccessibilityNodeInfo>` | 仅声明 |
| `static isListView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isListView(CharSequence className)` | `boolean` | [关联参考](../api/node.md) |
| `static isListView2(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isListView3(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isEditView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isSetTextView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isTextView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isScrollView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static refresh(final AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/node.md) |
| `static getParent(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static getChild(AccessibilityNodeInfo node, int idx)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static getEditText(HashMap<Integer, Integer> cache, AccessibilityNodeInfo node, ArrayList<AccessibilityNodeInfo> textList)` | `void` | 仅声明 |
| `static findListView(HashMap<Integer, Integer> cache, AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `checkParent(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `checkParent(AccessibilityEvent event, AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static isSeekBar(AccessibilityNodeInfo node)` | `boolean` | [关联参考](../api/node.md) |
| `findNodeInfoByText(List<AccessibilityNodeInfo> ret, AccessibilityNodeInfo node, String keyword, boolean start, boolean end)` | `void` | 仅声明 |
| `findAccessibilityNodeInfoByText(String keyword)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByText(String keyword, boolean all)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByText(String name, AccessibilityNodeInfo root)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByPinyin(String keyword)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByText(String name, int i)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByText(String name, int i, boolean all)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByLabel(AccessibilityNodeInfo root, String keyword)` | `List<AccessibilityNodeInfo>` | 仅声明 |
| `findAccessibilityNodeInfoByLabel(AccessibilityNodeInfo node, String name, int i)` | `AccessibilityNodeInfo` | 仅声明 |
| `findAccessibilityNodeInfoById(AccessibilityNodeInfo root, String name)` | `List<AccessibilityNodeInfo>` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoById(AccessibilityNodeInfo node, String name, int i)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `findAccessibilityNodeInfoByIndex(String name)` | `AccessibilityNodeInfo` | 仅声明 |
| `findAccessibilityNodeInfo(String name)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static nodeInParent(AccessibilityNodeInfo source, AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static checkClassName(AccessibilityNodeInfo node, String name)` | `boolean` | 仅声明 |
| `static checkClassName(AccessibilityEvent node, String name)` | `boolean` | 仅声明 |
| `static checkPackageName(AccessibilityNodeInfo node, String name)` | `boolean` | 仅声明 |
| `static checkPackageName(AccessibilityEvent node, String name)` | `boolean` | 仅声明 |
| `static getClassName(AccessibilityEvent node)` | `String` | [关联参考](../api/node.md) |
| `static getClassName(AccessibilityNodeInfo node)` | `String` | [关联参考](../api/node.md) |
| `static getPackageName(AccessibilityNodeInfo focusView)` | `String` | [关联参考](../api/node.md) |
| `static getPackageName(AccessibilityEvent event)` | `String` | [关联参考](../api/node.md) |
| `static hasChildNodeInfoClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoAllClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoNoneClick(AccessibilityNodeInfo node)` | `boolean` | 仅声明 |
| `static checkLetter(String text)` | `boolean` | 仅声明 |
| `static getEventText(StringBuilder buf, AccessibilityEvent event)` | `boolean` | 仅声明 |
| `static getEventText2(StringBuilder buf, AccessibilityEvent event)` | `boolean` | 仅声明 |
| `static getEventAllText(StringBuilder buf, AccessibilityEvent event)` | `boolean` | 仅声明 |
| `static getEventAllText(AccessibilityEvent event)` | `String` | 仅声明 |
| `static getEventContentDescriptionText(AccessibilityEvent event)` | `CharSequence` | 仅声明 |
| `static hasNodeInfoText(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoText(HashMap<Integer, Boolean> cache, AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoText(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoText(AccessibilityNodeInfo source, boolean isList)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoTextAux(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static hasChildNodeInfoTextAux(HashMap<Integer, Boolean> cache, AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static findCheckView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `static isListView(AccessibilityEvent source)` | `boolean` | [关联参考](../api/node.md) |
| `static findListView(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static isInListView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isGridView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isInScrollView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static getListView2(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `static getListView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static getListViewItem(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | [关联参考](../api/node.md) |
| `static isWebView(AccessibilityEvent event)` | `boolean` | 仅声明 |
| `static isWebView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isInWebView(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isInWebView2(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static getWebView(AccessibilityNodeInfo node)` | `AccessibilityNodeInfo` | 仅声明 |
| `static getWebScrollView(AccessibilityNodeInfo source)` | `AccessibilityNodeInfo` | 仅声明 |
| `static isClickable(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
| `static isImageView(AccessibilityNodeInfo source)` | `boolean` | 仅声明 |
| `static isAccessibilityFocusable(AccessibilityNodeInfo source)` | `boolean` | [关联参考](../api/node.md) |
