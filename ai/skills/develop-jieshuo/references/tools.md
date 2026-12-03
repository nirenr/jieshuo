# 扩展工具

通过扩展工具的创建入口建立项目；入口为 `main.lua`，可选 `init.lua` 中使用 `appname` 设标题。项目内包含所需资源，通常独立界面运行。导入包为 `.xpk`。

示例 `../assets/tool/main.lua` 使用 `require "import"`、`import "android.widget.*"`、`activity.setTitle` 和 `activity.setContentView`。用本机 Android Lua 桥接创建 TextView、Button、LinearLayout，给按钮直接设可读文字，事件通过 `onClick` 处理。不要假定独立界面能直接取得启动前焦点。对外部服务、存储、网络分别确认权限与错误提示。先测试手动启动、所有按钮、返回键和再次启动，再测试语音或手势。
