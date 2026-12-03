# Lua 点击流程、步骤语法与回调（2.1）

完整手册已扩展到 [点击引擎导航](../click/README.md)，原链接保留。开发点击流程前必读：

- [表结构与嵌套](../click/table.md)
- [选择器与条件](../click/selectors.md)
- [重试、重复与延时](../click/schedule.md)
- [Lua 函数步骤](../click/functions.md)
- [坐标、手势和颜色](../click/coordinates.md)
- [回调、循环和取消](../click/lifecycle.md)
- [示例与静态检查](../click/examples.md)

## 立即使用的规则

`service.click({"甲","乙"})` 是候选，不是连续点击；`service.click({{"甲","乙"}})` 才是顺序。内层首步应是字符串（或有效候选子表），直接 Lua function 只在后续步执行。外层字符串不解析调度前后缀。失败后若已排入重试，不自动回退外层分支；嵌套后续子流程失败可能继续父流程。空子表和异常可能无回调。

```lua
service.click({{"<搜索#1>5$500"}},function(ok,buttons,name,idx)
  service.speak(ok and "定位流程结束，请核对焦点" or "定位失败")
end)
```

`>` 后缀是有限尝试次数（首轮计入）；`<` 后缀为重复，首次未找到可能直接失败，不能用 `>N` 保证组合重试；`$` 是尝试后的等待，默认 1000ms；前缀 `<` 仅对普通节点点击有效，不能阻止动作或数字坐标解析中的副作用；前缀 `?` 可选，组合为 `<?`。如需真正延迟启动，使用 `service.postClick(ms,t[,callback])`。

命名 `%函数#i` 接收焦点和未转换的 i（默认 -1）；返回 true、节点、表有专门分支。后续直接函数只接收焦点，nil 推进，字符串成为下一步，其他非表类型转字符串；true 不是成功占位。动态表达式默认禁止。详情见分篇手册。

即时返回 true 与回调 true 均非业务成功；回调 `(ok,buttons,name,idx)` 可能同步、延后或缺失。`loopClick(ms,count,t)` 是按周期启动的有限循环而非串行完成循环，受授权条件影响。`cancelAll()` 与 `cancelAll(true)` 会影响全局，不能作为本项目常规清理。普通指令见 [commands.md](../commands.md)；标准 Lua 解析器不能据省略 then 判定本解说脚本错误。
