# 点击引擎示例与测试

以下是独立插件练习。设备测试前确保服务连接，选择无害页面；含“搜索”的标签示例需要实际存在的控件，默认只聚焦。没有 Android 真机验证。

| 示例 | 文件 | 测试重点 |
|---|---|---|
| 有界定位 | [click-flow](../../examples/click-flow/main.lua) | 首次返回值、超时、回调只报告一次 |
| 只朗读的顺序流程 | [click-sequence](../../examples/click-sequence/main.lua) | 固定动作、延时、回调 |
| 候选分支只聚焦 | [click-branch](../../examples/click-branch/main.lua) | 首步失败才回退、实际页面核对 |
| 全局函数与直接函数 | [click-functions](../../examples/click-functions/main.lua) | 两类返回约定、nil 后续推进 |

## 测试矩阵

| 输入形状 / 条件 | 应核对的行为 |
|---|---|
| `{ "甲", "乙" }`，甲存在 | 只处理甲；外层 idx=0 |
| `{ "甲", "乙" }`，甲无乙有 | 只处理乙；外层 idx=1 |
| `{{"甲","乙"}}` | 甲后再处理乙；最后一次回调 idx 通常 3 |
| 首步不存在且无重试 | 可继续其他外层候选 |
| 首步不存在但带 `>3` | 已排入重试，通常不会试外层其他分支 |
| 后续子候选全失败 | 父流程仍可能继续 |
| 后续 `function() return nil end` | 同步推进，不当作失败 |
| 后续 `function() return true end` | true 转字符串，不当成功占位 |
| 命名函数返回 true | 成功占位，不额外点击 |
| 空后续子表 | 无法保证结束回调；超时反馈 |
| 重复首轮未命中 | 不应期待按重试次数继续；组合有额外限制 |

## 静态检查

`python scripts/check_click.py path/to/click.json` 检查 JSON 表结构（相当于只含字符串/数组的 LuaTable，不是普通指令文件，也不是 Lua 解释器）。检测外层调度误用、空/非数组元素、无效首项、错误后缀、过大重试和坐标/动态求值警告。JSON 不支持 Lua function/Java node；包含这类元素请依 [functions](functions.md) 手动检查。检查通过不是点击语义、目标控件或真机成功证明。工具不会执行 Lua、联网或操作手机。

也可以查询 `python scripts/lookup.py ClickRunnable.canClick` 和 `python scripts/lookup.py TalkManAccessibilityService.loopClick`。先读行为手册再用声明。
