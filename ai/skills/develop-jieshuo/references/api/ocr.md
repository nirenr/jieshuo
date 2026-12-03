# OCR、截图与图片识别

以下为行为核对的调用入口；不保证所有设备、授权与识别引擎可用。图像可能含私人信息；必须明确用户主动请求、确认识别引擎是否向外部服务传输图片，不处理受保护画面，不擅自保存或转发。对于无权限或会员/识别引擎未加载，不绕过限制。

| 调用 | 说明 |
|---|---|
| `service.getScreenShot(listener)` | 截图；通常需要 Android 5+ 和有效权限；也有 Rect/node 重载 |
| `service.ocrScreen(listener)` | 异步全屏 OCR；无参数重载 `ocrScreen()` 是另一类内置功能入口 |
| `service.ocr(rect,listener)` | 指定矩形 OCR，Rect 使用 Android 坐标；部分条件下可能直接返回 |
| `service.ocrScreen2()` | 另一识别入口，具体设置决定行为，不能假定返回识别字符串 |

回调 `com.nirenr.screencapture.ScreenCaptureListener`：`onScreenCaptureDone(bitmap)`、`onScreenCaptureError(message)`。Bitmap 的生命周期、空值与回收需按实际版本验证；不回收宿主仍在使用的对象。

OCR 回调 `com.nirenr.talkman.ai.OcrResult$OCRListener`：`onDone(result)`、`onError(message)`。Java 内部接口类名使用 `$`；通过 `luajava.createProxy` 构建。`result.getString()` 可取文本，`getStringList()` 为 Java String[] 数组，`getItems()` 为结果条目数组；`getJson()` 返回 JSON 对象。部分结果只有文本，没有可靠位置。OcrItem 的 text、x、y、width、height、size、confidence 字段需结合引擎核对，不能把识别坐标直接当作原屏幕坐标或无条件点击。

`ocrScreen(listener)` 在引擎未加载/权限不满足等情况下可能没有回调。要做超时提示和一次性完成状态；超时不代表底层识别已取消，不要重复启动无限次。完整最小示例见 `examples/ocr-preview/main.lua`。用于用户主动触发的单次识别，实际运行前确认当前设置、授权和引擎，退出或过期后不要继续自动操作。

截图和 OCR 的异步回调需区分请求启动、图像获得、识别完成三个阶段；无关或失败时给出简洁反馈。标准 Lua/桌面模拟无法验证 Android 截图、权限和识别服务。
