# 项目结构、安装包和验证

| 类型 | 交付形式 |
|---|---|
| 插件 | 项目目录及可选 .ppk；ZIP 根直接包含 main.lua |
| 独立工具 | 项目目录及可选 .xpk；ZIP 根直接包含 main.lua |
| 超级语音 | 项目目录及可选 .vpk；ZIP 根直接包含 main.lua |
| 普通指令 | UTF-8 文本文件，文件名即口令名称，不默认加扩展名；也可贴到编辑器 |
| 手势功能 | 单独 Lua 文件和绑定说明 |
| 手势整包 | .gpk；必须依据目标版本的导出样例 |

项目包采用 ZIP 容器，但与 Agent Skill ZIP 层级不同：项目包不再套一层同名项目目录。名称中的下划线、括号可能被导入流程截断；使用简单中文名称，并在导入确认时核对。不要写死绝对路径，优先通过本机资源管理导入或各类创建入口操作。安装后检查项目出现，再启用对应方案或语音能力。覆盖前备份。

脚本（仅本地，不连接手机）：
```
python scripts/project.py check plugin assets/plugin
python scripts/project.py pack plugin assets/plugin 读出焦点.ppk
python scripts/project.py pack tool assets/tool 计数练习.xpk
python scripts/project.py pack voice assets/voice 复述练习.vpk
```
`check` 检查结构并在存在 luac 时做语法检查；没有 luac 时明确跳过。脚本不执行 Lua、不修改源项目、不自动安装；不支持 gpk。实际导入和运行必须在目标设备测试。
