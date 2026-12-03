# 解说 LuaJava：桥接边界、公开类与回调

配合 [LuaJava 基础](luajava.md) 使用。本次为 `com.luajava` 全部公开顶层和公开成员类型建立索引。桥接内部 Java 类声明用于排错与识别，不意味着 Lua 应直接调用 native 方法或创建 LuaState。

## 1. 角色区分

| Java 类 | 用途与 Lua 开发建议 |
|---|---|
| LuaState / LuaStateFactory / LuaStack / LuaJavaAPI | 栈、虚拟机、反射和类型转换内部实现。现有宿主已初始化，使用 Lua 层 `luajava` 函数，不自行创建、关闭或操作宿主栈，不调用 JNI 地址入口 |
| LuaObject / LuaFunction / LuaTable / LuaList / LuaString | Java 对 Lua 值、表、函数、字符串及集合的封装。Lua 中优先用原生 table/function/string，按目标方法声明转换；Java 包装对象与原生表不一定相同 |
| LuaMetaTable | Java 对象自定义 Lua 元方法接口，只有确有相应对象或接口才使用 |
| LuaInvocationHandler / LuaMethodInterceptor / LuaAbstractMethodInterceptor | 接口代理与 Java 类增强内部桥接；业务使用 `luajava.createProxy`，不直接构造拦截器 |
| JavaFunction / LuaException / Console | 宿主注册 Java 函数、错误与控制台。不要替换运行器或吞掉异常 |

## 2. 准确的类和方法

- 显式 `import "com.androlua.LuaDialog"` 或 `local Dialog=luajava.bindClass("com.androlua.LuaDialog")`，类对象按构造参数调用；Java 点调用 `obj.method(arg)`。不要使用 `obj:method(arg)` 额外传 self。
- 同名类必须用完整限定名；Java 嵌套类/接口使用 `$` 二进制名（声明索引采用点式 Java 源语言全名），例如 `com.androlua.Ticker$OnTickListener`。
- Java List/array 通常从 0 起，`LuaTable` 原生序列从 1 起；回调中的 position、步骤 # 序号有各自转换规则。查询 `scripts/lookup.py --class com.androlua.LuaActivity` 可定位构造及父类，`--fields LuaBitmapDrawable` 查看公开字段名称，不要修改内部字段。
- `nil` 对 Java 为 null；不能用于基本类型，多个引用类型重载时可能歧义。尽量传实际 Android/Java 对象，必要时使用 `luajava.bindClass` 与明确构造，避免凭空猜测强制类型函数。`pcall` 只能捕获同步 Lua 错误，不能保证捕获后续回调失败。
- `luajava.astable(obj[,true])` 适合已知 Java Array/Collection/Map；不要无条件递归转换任意宿主对象，避免循环引用和泄露数据。`tostring(JavaString/CharSequence)` 才用于 Lua 字符串操作，字符索引与 Java UTF-16 不同。

## 3. 接口代理

单方法 Java interface 可使用 Lua 函数或命名表代理；多方法接口优先按实际 Java 方法名写命名表。接口名字大小写、参数顺序与返回类型必须准确。

```lua
require "import"
local listener=luajava.createProxy("android.view.View$OnClickListener",{
  onClick=function(v)
    v.setContentDescription("已触发")
  end
})
-- 在自己的 Activity 中 button.setOnClickListener(listener)
```

代理根据方法名找到 Lua 函数并调用，传 Java 实参，不额外传 proxy 或 self；缺少方法时布尔返回 false、数字/原始类型尝试 0、引用类型返回 null。返回 nil 也可能被转换为这些默认值，异常可能经宿主 sendError 报告后给默认值。因此不要把“无异常”当成回调已执行。对于 `onLongClick` 等 boolean 回调明确返回 true/false，避免吞掉用户操作。

线程环境由调用 Java 方法的线程决定，不保证自动切换 UI 线程。耗时工作、跨 LuaState 调用、监听的注销按宿主异步手册处理。回调参数如 Cursor、AccessibilityNodeInfo、Bitmap 的生命期可能仅限当前操作，不在后台长期保留失效对象。

## 4. 安全和证据

不使用桥接反射私有方法、任意动态 Dex、账户授权、系统命令或任意代码执行来补齐缺失功能。Android API、AndroLua 公开声明、解说专有方法要分别标注；无法验证的构造/重载，先提供本机无副作用最小测试，不编造方法名。完整类索引见 [index](../index/README.md)。
