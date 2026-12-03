# 定制 Lua 5.3.3 与扩展标准库

基线为解说随附的 Lua 5.3.3 定制运行时，并含部分 Lua 5.1/5.2 兼容入口。不能简单用标准 Lua 5.4 判定所有扩展语法和库是否支持。下面列举已核对的常用扩展；更多 Java 声明见索引。新功能先用设备的小测试确认。

## Lua 基础与中文文本

用 Lua `local`、`if ... then ... end`、`pcall`、`ipairs`、`pairs`、`string.format` 等；Lua 模式不是 JavaScript 正则，`|` 不是“或”，`%` 是模式转义；纯文本匹配可用 `string.find(text, keyword, 1, true)`。Lua 的 `#text` 与 `string.sub` 按字节；Java String.length 与选择索引通常按 UTF-16；两者都不能直接当作视觉上的字符数。定制 utf8 扩展的部分 API 按码点，部分按字节，不能混用。

| 扩展 | 参数、返回与限制 |
|---|---|
| `utf8.len(s[,i[,j]])` | 长度；可选区间按字节位置，推荐只传 s；不代表字形簇数量 |
| `utf8.sub(s,i[,j])` | 按 Unicode 码点起止位置截取，含末位，支持负索引 |
| `utf8.reverse(s)` | 按码点反转，可能拆开组合字符/Emoji 序列 |
| `utf8.lower/upper/title/fold(s)` | Unicode 大小写转换，传数字可返回转换码点 |
| `utf8.byte(s[,i[,j]])` | 按码点位置返回一个或多个码点值 |
| `utf8.codepoint(s[,i[,j]])` | 区间使用字节位置，避免与 utf8.byte 混用 |
| `utf8.char(...)` | 将码点值转换为 UTF-8 字符串 |
| `utf8.insert(s, pos, text)` / `utf8.insert(s,text)` | 在码点索引对应位置插入或追加 |
| `utf8.remove(s,i[,j])` | 删除码点区间，省略 j 时为直到末尾；不是默认只删一字 |
| `utf8.find(s,pattern[,init[,plain]])` / `utf8.match(...)` | 定制 Unicode 模式操作，位置以该扩展语义为准；复杂用法先测 |
| `utf8.gmatch(s,pattern)` / `utf8.gsub(s,pattern,repl[,n])` | 迭代或替换 Unicode 匹配；Lua 模式而非通用正则 |
| `utf8.codes(s)` / `utf8.offset(s,n[,i])` | 码点迭代/字节偏移；不要把返回字节索引用于 Android 文本选区 |

扩展还提供 `utf8.escape`、`charpos`、`next`、`width`、`widthindex`、`ncasecmp`；此处仅记录名称，复杂参数先补充可靠参考。定制字符串库也有 `string.gfind`，不要把它等同于所有 Lua 实现的旧 gfind。

```lua
local text = "解说开发"
local n = utf8.len(text)
local first = utf8.sub(text, 1, 2)
-- n == 4，first == "解说"
service.speak(first .. "，共" .. tostring(n) .. "个码点")
```

## table 扩展

| 扩展 | 含义 |
|---|---|
| `table.size(t)` | 统计实际键值对数量，和序列长度 `#t` 不同 |
| `table.clear(t)` | 原地清空键值对，不返回新表 |
| `table.find(t,value[,key])` | 使用原始值比较，从指定遍历键继续找；返回匹配键或 nil，顺序不是稳定排序 |
| `table.gfind(t,value[,key])` | 返回迭代器，逐次产生匹配键 |
| `table.clone(t)` | 定制递归复制表值，保持元表引用关系；不是通用 Java 对象深拷贝 |
| `table.const(t)` | 定制常量表入口；若需修改请不要对业务可变表使用，具体保护行为按设备核对 |

还有兼容入口 `table.foreach`、`table.foreachi`、`table.maxn`、全局 `unpack`、`loadstring` 等；优先 Lua 5.3 通用写法 `table.unpack` 与显式循环。不要动态执行不可信字符串。

## io 扩展（文件权限仍由 Android 决定）

| 扩展 | 参数与返回 |
|---|---|
| `io.readall(path)` | 整文件文本；打开失败时 nil、错误、错误码；大文件不宜一次读取 |
| `io.saveall(path, text, ...)` | 覆盖写入，关闭文件结果；不是追加，不自动创建父目录 |
| `io.info(path)` | 文件状态表：size（字节）、atime/ctime/mtime（秒）、mode（文件类型位）；失败 nil 及错误信息 |
| `io.isdir(path)` | 布尔是否目录；不存在时返回 nil 及错误，而不是简单 false |
| `io.mkdir(path[,mode])` | 创建单级目录；权限 mode 建议显式给八进制语义对应的十进制数，如 448（0700）；父目录需存在。不要扩大访问权限 |
| `io.ls(path)` | 返回目录名称的 Lua 表，可能包含 . 和 ..；顺序不保证 |
| `io.dir(path)` | 目录迭代器；长时间持有需注意释放 |

文件读写优先 `io.open` + 检查 + close。扩展表已在本次 Linux 定制内核构建中对部分行为做断言测试，Android 读写权限没有验证。详见 [存储](storage.md) 与 `tests/native_extensions.lua`。

## import 辅助全局

`require "import"` 后：`each(collection)`（Java iterator）、`enum(enumeration)`、`dump(value)`（格式化调试，不用于序列化敏感信息）、`getids()`（布局 ID 表）、`printstack()`、`loadlayout`、`loadmenu`、`loadbitmap`、`task`、`thread`、`timer`。后台任务函数为新 LuaState，不能依赖闭包捕获 UI 控件。见 [LuaJava](luajava.md) / [异步](async.md) / [布局](layout.md)。

## 定制语法（不是 JavaScript）

本次使用同源定制内核在 Linux 编译并实际运行断言，确认下列语法成立。正常交付优先用显式 `then`、`do`、标准 `and/or/not/~=` 和普通 `function`；仅用户要求或已有项目使用扩展时保留它们。标准 luac 无法解析扩展，不能据此判定解说脚本错误。

```lua
if true
  print("允许省略 then")
end
for i=1,5 do
  if i==3 then continue end
  print(i)
end
local value=2
switch value do
case 1 then print("一")
case 2,3 then print("二或三")
default print("其他")
end
local twice=lambda(x):x*2
assert(twice(3)==6)
assert(2 != 3 && !false || false)
```

解析器还有其他扩展关键字（如 `when`、`defer`），本版不对未做断言的写法提供保证。`tests/native_extensions.lua` 可用于目标定制运行时的纯 Lua 兼容性检查；其中临时文件读写需要可写临时目录，在手机上需由用户选定合适路径。避免将测试当作实际业务入口。
