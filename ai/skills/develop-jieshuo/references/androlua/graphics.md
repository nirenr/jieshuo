# 图形、图片、动画及相机

## LuaDrawable 与 LuaAnimation

`LuaDrawable(LuaFunction)` 以自定义 Lua 绘制函数创建 Android Drawable。首次 draw 时回调 `(canvas,paint,drawable)`，若返回 LuaFunction，该返回函数作为后续 `(canvas)` 绘制回调并缓存；若不返回函数，则原回调每次绘制都调用。第一次若返回函数，同次绘制也会调用它。`getPaint()` 返回 Paint；`setAlpha(int)`、`setColorFilter(ColorFilter)` 修改 Paint。保持回调短小，不执行网络、朗读长文、阻塞或修改其他窗口。

```lua
require "import"
import "com.androlua.LuaDrawable"
local d=LuaDrawable(function(canvas,paint,self)
  paint.setColor(0xFF3B82F6)
  canvas.drawRect(0,0,120,60,paint)
end)
-- d 可以作为自己 Activity 内某个 View 的背景；另提供可读文字。
```

`LuaAnimation(LuaFunction)` 的 `applyTransformation` 先调用 `(interpolatedTime,transformation)`；未缓存内部函数时又调用 `(interpolatedTime,transformation,self)`，若返回函数再执行它。不要把回调当作每帧只调用一次；动画只能用纯绘制变换、不放带副作用的业务动作。继承 Animation 的时长/启动与 Android 生命周期另核对。

## 位图和 Drawable

| 类 | 调用范围 / 注意事项 |
|---|---|
| LuaBitmap | 静态图片加载辅助，重载接受 LuaContext 与路径等；见 [LuaBitmap](../index/LuaBitmap.md)。优先已授权的项目本地资源，注意大图解码内存和网络加载 |
| LuaBitmapDrawable | `LuaBitmapDrawable(LuaContext,path[,defaultDrawable])`；可设置 scaleType、fillColor、alpha，持有缓存/异步图片；`gc()` 清理。不要传不可信网址或复用已经清理的实例 |
| NineBitmapDrawable | 路径/Bitmap 或带四个边界参数的构造；资源必须符合九宫格实现要求，先用本地有效图片；不当边界可能抛异常 |
| LoadingDrawable | `LoadingDrawable(Context)`，有 setColor、setStrokeWidth 等；用于视觉等待反馈，不代表实际任务状态；要另外提供可读状态 |
| GifDecoder | 输入 byte[]、路径或 InputStream 与 GifAction；继承 Thread，`start()` 后异步解码。`GifAction.parseOk(boolean,frameIndex)` 中 -1 表示结束/失败报告，正值为已读帧数。`getFrameImage(n)`、`getFrame(n)` 的 n 按 0 起索引；`getFrameCount()`、`getDelay(n)`；`free()` 释放，先停止消费帧。不要对超大、不可信 GIF 无限制解码 |

使用图像时提供读屏可用的内容描述或旁边文字。绘制成功不能代替可访问性。

## 相机

`LuaCameraView(Context)` 为旧 Camera + SurfaceView，具备 `takePicture(Camera.PictureCallback)`、预览回调、闪光灯和缩放等接口；依 Surface 生命周期及相机权限。`LuaCameraView2` 是 Fragment（不是 View），有 `newInstance()` 及宿主相机/识别控制，不是普通 Lua 布局类。两者涉及设备权限和隐私：不自动启相机或后台抓取、不绕过权限；若需求是用户明确触发拍照，需按目标 Android 版本、前后台与资源清理实测。声明存在不保证可独立嵌入扩展工具，默认先用已验证的系统相机/解说识别入口。相关完整签名在独立索引。
