# LuaCameraView — 公开声明索引

Java 全名：`com.androlua.LuaCameraView`。类型：class。本类直接声明 **19** 条方法/构造，公开字段 **0** 条。

分类参考：[使用说明](../androlua/graphics.md)。仅本类直接公开声明；继承方法查看父类；构造、字段、回调均不保证 Lua 可调用。 Android 真机未测。

继承：`SurfaceView`。父类的公开方法未重复统计。

接口：`Camera.AutoFocusCallback, Camera.PictureCallback, Camera.ShutterCallback, Camera.PreviewCallback, Camera.FaceDetectionListener, Runnable`。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `LuaCameraView(Context context)` | `—` | 构造；仅声明 |
| `loadSound()` | `void` | 实例；仅声明 |
| `loadSound(String path)` | `void` | 实例；仅声明 |
| `setPreviewCallback(Camera.PreviewCallback callback)` | `void` | 实例；仅声明 |
| `setFlashMode(boolean bool)` | `void` | 实例；仅声明 |
| `isFlashMode()` | `boolean` | 实例；仅声明 |
| `takePicture(Camera.PictureCallback callback)` | `void` | 实例；仅声明 |
| `onAutoFocus(boolean success, Camera camera)` | `void` | 实例；仅声明 |
| `onPictureTaken(byte[] data, Camera camera)` | `void` | 实例；仅声明 |
| `onShutter()` | `void` | 实例；仅声明 |
| `onPreviewFrame(byte[] data, Camera camera)` | `void` | 实例；仅声明 |
| `onFaceDetection(Camera.Face[] faces, Camera camera)` | `void` | 实例；仅声明 |
| `log_d(String log)` | `void` | 实例；仅声明 |
| `setFaceDetectionListener(Camera.FaceDetectionListener listener)` | `void` | 实例；仅声明 |
| `run()` | `void` | 实例；仅声明 |
| `zoomSmall()` | `int` | 实例；仅声明 |
| `zoomBig()` | `int` | 实例；仅声明 |
| `getZoomMax()` | `int` | 实例；仅声明 |
| `setZoom(int i)` | `void` | 实例；仅声明 |
