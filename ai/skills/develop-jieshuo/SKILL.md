---
name: develop-jieshuo
description: 编写、修改、检查和打包解说（Jieshuo）安卓读屏的 Lua 插件、普通指令、手势绑定和方案内功能、独立扩展工具、普通语音指令与超级语音指令。用户提到解说插件、解说指令、手势工具、ppk、xpk、vpk、gpk 或要求相关安装、调试时使用；不用于其他自动化平台的同名功能。
---
# 解说开发

## 使用流程
1. 识别需求：能绑定现成动作则优先说明绑定；普通指令是逐行文本；插件为服务 Lua 项目；手势功能为方案脚本；独立工具为 Activity 项目；超级语音为接收识别文本的服务 Lua 项目。
2. 仅按需求加载下表中的参考；先阅读对应类型的运行约定与接口，使用 `assets/` 中的最小模板。不可凭经验编造 service 方法、签名、控件名、ID 或文件格式。
3. 优先完成可独立验证的最小功能。需要真实界面时请用户提供实际标签、节点 ID 或起始页面；未知部分明确标注参数或条件，不把占位值伪装成可用成品。对空焦点、空文本、找不到目标、权限不足给出反馈；有限重试，不无限循环；异步调用不得将启动成功解释成完成成功。
4. 仅使用用户授权的操作；不可隐蔽收集或发送数据，不自动确认支付、删除或发送等重要操作，不把识别文本当代码执行。生成代码前检查副作用和依赖。
5. 交付完整文件，而不只是片段：作品类型、文件清单、可保存文件或实际可下载文件、参数、安装/绑定、测试与预期、失败处理。若要求安装包，按 `references/packaging.md` 打包，能运行脚本时用 `scripts/project.py`。不要把技能 ZIP 当作解说安装包。
6. 区分文件检查、Lua 语法检查、模拟测试、Android 真机测试，只有实际完成的检查才可标为通过。没有设备连接时写明未真机验证。
7. 修复时先取得当前完整作品和错误提示，尽量最小修改；保留用户已有功能、数据和原文件。测试新版本时保留副本。

## 按任务读取
| 任务 | 阅读 | 模板 |
|---|---|---|
| 普通指令、同名语音指令 | [指令语法](references/commands.md)、[用户指令教程](references/guides/指令.md)、[语音指令](references/guides/语音指令.md) | `assets/command/教程问候` |
| 插件 | [接口与上下文](references/runtime.md)、[插件教程](references/guides/插件.md) | `assets/plugin/main.lua` |
| 手势绑定、方案功能 | [手势约定](references/gestures.md)、[接口与上下文](references/runtime.md)、[手势教程](references/guides/手势.md) | `assets/gesture/读出焦点.lua` |
| 独立工具 | [工具约定](references/tools.md)、[工具教程](references/guides/工具.md) | `assets/tool/main.lua` |
| 超级语音 | [超级语音约定](references/voice.md)、[接口与上下文](references/runtime.md)、[超级语音教程](references/guides/超级语音指令.md) | `assets/voice/main.lua` |
| 文件交付、打包 | [打包约定](references/packaging.md) | `scripts/project.py` |
| 设置、菜单、日常用法 | `references/guides/README.md` 中的目录 | 无 |

## 强制区别
- 普通指令：名称即文件名，不擅自追加 .txt；空行可能开启候选分支，不作普通排版空行。
- 插件/工具/超级语音：项目内直接包含 main.lua，分别使用 .ppk/.xpk/.vpk。
- 手势功能 Lua 的布尔 true 表示处理成功；false 允许在适用条件下尝试回退。并非所有手势、编辑模式和动作绑定都保证回退。
- 超级语音读取全局 cmd，不把第二个位置参数当 cmd；命中返回布尔 true，无关返回 false。
- 工具界面使用 activity；不假定拥有当前读屏焦点或插件的服务上下文。
- 完整 .gpk 需要匹配目标版本的方案导出样例；仅有单个脚本时交付脚本和手动绑定步骤，不造整包。

## 版本边界
此包是依据现有解说教程及本次可访问材料重建的可移植版，不是先前已安装技能的原始导出。没有 Android 真机测试。以用户设备上的解说版本、可用权限和真实导出样例为准。参考不覆盖的接口须补充可靠资料或明确留待验证。
