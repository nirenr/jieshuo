# LuaJava 桥接与 Java/Android 方法

解说使用定制 LuaJava；以下为行为静态核对，不代表每一 Java 类均可访问。允许 Lua 调用宿主和 Android 类的公开方法，受反射、重载、系统版本、权限和类加载影响。

## 导入、创建对象、调用

```lua
require "import"
import "android.graphics.Rect"
local rect = Rect()
local focus = node or service.getFocusView()
if focus then
  focus.getBoundsInScreen(rect)
  service.speak(tostring(rect.left) .. "," .. tostring(rect.top))
end
```

以上是服务入口示例。没有 service 的工具需先判断；不要在独立 Lua 解释器中期待 Android 类可用。也可用 `local Rect=luajava.bindClass("android.graphics.Rect")` 获得类对象。

| 写法 | 作用 |
|---|---|
| `require "import"` | 加载导入器及常用全局辅助函数 |
| `import "android.widget.TextView"` | 导入一个类，通常以短名访问 |
| `import "android.widget.*"` | 注册包前缀，按需查类 |
| `import {"android.widget.Button", "android.widget.LinearLayout"}` | 导入多个名字 |
| `luajava.bindClass("java.util.ArrayList")` | 返回 Java 类对象；用返回值局部化 |
| `Class(...)` / `luajava.new(Class, ...)` | 通过桥接创建 Java 对象，参数须匹配构造器 |
| `luajava.newInstance("类全名", ...)` | 按类名构造对象 |
| `obj.method(arg)` | 桥接绑定的 Java 方法，优先点调用，不要照搬 Lua 的冒号调用 |
| `obj.property` / `obj.property=value` | 可访问公开字段或尝试 JavaBean getter/setter；不是任意属性均可赋值 |
| `luajava.instanceof(obj, Class)` | 检查 Java 类型 |
| `luajava.getContext()` | 当前桥接上下文，不能假设一定 Activity |

默认导入查找包括 `java.lang`、`java.util`、`com.androlua` 和 `com.nirenr.talkman` 等；仍推荐明确写类名，避免同名类冲突。内部类可用 `$` 全名，import 的简写 `_` 会被转换为 `$`；若类本身含下划线须谨慎。`luajava.override`、`loadLib`、`coding`、`clear` 也有注册入口，但不在推荐常用接口范围内，除非已核对具体用法和风险。

## 类型、重载与索引

| Lua 值 | Java 侧 |
|---|---|
| `nil` | null（不适用于必需基本类型）；重载可能产生歧义 |
| `true/false` | boolean/Boolean；不要传字符串 "true" |
| Lua 字符串 | String，亦可匹配 CharSequence 等可接收 String 的类型 |
| 整数 / 浮点数 | 桥接按 Java 参数类型转换；同名 int/double 重载需明确实际行为 |
| table | 可适配 LuaTable、数组、List、Map、接口代理；视目标参数类型而定 |
| function | 可适配 LuaFunction、LuaObject 或 Java 接口；多方法接口优先命名表 |
| userdata | Java 实例或 Lua 桥接对象，需目标类型兼容 |

Lua 表从 1 开始；Java List 的 `list.get(0)` 是第一项，`list.size()` 得长度；Java 数组直接索引通常从 0 开始，可先 `luajava.astable(array)` 转成 1 起始的 Lua 表；`#` 对普通 Lua 序列可用，Java 对象优先显式使用 size/length 或转换。`luajava.astable(list)` 转换 Collection；Map 转键值表；第二参数 true 有递归转换分支，复杂对象/循环结构慎用。Java 节点不是 JSON 数据。

```lua
require "import"
local list = service.findAccessibilityNodeInfoByText("搜索")
if list and list.size() > 0 then
  local first = list.get(0)
  service.speak(service.getText(first))
end
```

数组构造可使用 `luajava.newArray(Class, length)` 与 `luajava.createArray("类全名", table)`（仅确认桥接有入口，复杂多维参数以目标版小测试为准）。更简单的 Java 集合示例：

```lua
require "import"
import "java.util.HashMap"
local headers = HashMap()
headers.put("Accept", "application/json")
-- Java Map 已明确类型，减少与其他 Http.get 重载的混淆。
```

## 回调接口

`luajava.createProxy("java.lang.Runnable", {run=function() ... end})` 建立代理。Java 接口构造简写 `View.OnClickListener{onClick=function(v) ... end}` 也受桥接支持。单方法接口可直接传 Lua function；多方法接口应提供每个方法名及正确参数。代理会根据返回类型转换；未实现方法时可能返回 false/0/null，不等于成功。Lua 错误可能经宿主报告而非抛到外层，调试时要检查回调日志。

```lua
require "import"
local listener = luajava.createProxy("java.lang.Runnable", {
  run = function() service.speak("延时练习") end
})
service.getHandler().postDelayed(listener, 500)
```

主线程回调适合短 UI 更新；耗时网络用 Http 或任务。不能把当前节点长期传进线程后假设仍有效。详见 [异步](async.md)。

## 常用系统对象（平台接口，不是解说扩展）

Android `AccessibilityNodeInfo`（节点）、`Rect`（边界）、`Bundle`（动作参数）、`Intent`（应用/页面）、`View`/`TextView`/`Button`、`JSONObject`/`JSONArray`、`java.io.File`、`java.util.ArrayList/HashMap`。具体 Android 版本和权限以设备为准。不要假设有 `auto.waitFor`、`text(...).findOne()`、`device.width`、`toastLog`、`setInterval`、DOM 等其他平台接口。

进阶及公开桥接类角色见 [bridge-details.md](bridge-details.md)，内置类的具体用法见 [AndroLua](../androlua/README.md)。
