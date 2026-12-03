# 解说开发 Skill 2.1.0（JIESHUO-DEV-2.1.0）

用于解说 Android 读屏的插件、普通指令、手势绑定与功能脚本、扩展工具、普通语音、超级语音开发。不是解说安装包。基于本次提供的源码快照与教程，Lua 5.3.3 定制环境，具体应用版本未确定。

## 如何使用

- 支持 Agent Skills：将完整 develop-jieshuo 文件夹/ZIP 按客户端规则安装；使用 `develop-jieshuo` 或“使用解说开发技能”。
- 支持网页：读取 https://jieshuo.ltd/ai/skills/develop-jieshuo/SKILL.md 和 https://jieshuo.ltd/ai/llms.txt 。网络访问失败时下载 ZIP，手动提供 SKILL.md、相关参考和模板正文。
- 普通 API：调用端读取服务器 `ai-system-prompt.txt` 和 `ai-context/` 对应任务文本，作为开发规则与上下文加入模型请求。不要仅发送网址，不要每次聊天加载全部声明索引。
- MCP：旧版后端如采用固定文档列表，需要更新资料目录白名单才会检索到新 API 和声明索引；本包不部署或修改后端。

## 2.1 重点增强

- [AndroLua 全类参考](references/androlua/README.md)：com.androlua（含 util）60 个公开顶层类型、21 个公开成员类型，com.luajava 16 个公开顶层类型、1 个公开成员类型；逐类声明/字段索引与分类行为手册。
- [service.click(t) 专章](references/click/README.md)：7 个主题分篇，首项、嵌套、函数、计数、坐标、回调、循环及取消。保留原 `references/api/click-flow.md` 入口。
- [LuaJava 细节](references/api/bridge-details.md)；新增 7 个独立示例和 JSON 点击表静态检查。
- 旧网站地址、用户教程和作品格式不变。API 调用端可另按需加载 `ai-context/click.txt`、`androlua-ui.txt` 等，不必全部拼接。

## 资料目录

[SKILL.md](SKILL.md) 是技能入口；[API 导航](references/api/README.md) 为分模块的行为核对手册；[公开声明索引](references/index/README.md) 包含 118 个公开类型、2547 条方法/构造声明；`api-index.json` 用于机器查询；[内置动作](references/api/builtins.md) 202 条标签；[用户教程](references/guides/README.md) 为普通用户阅读资料。

[进阶示例](examples/README.md) 包含 17 个完整项目，assets/ 有五类最小模板。`scripts/lookup.py` 查询声明、类、字段和索引内继承；`scripts/check_click.py` 检查纯字符串点击表 JSON 结构，`scripts/project.py` 本地检查和打包（Python 3.9+）。`tests/` 是纯 Lua 断言和局部模拟；[验证记录](references/testing.md) 说明已验证范围。程序不连接手机、不执行项目 Lua。不要仅凭声明生成接口；软件权限、UI、LuaJava 和真实安装未真机测试。HTTP 存在安全限制，见 [HTTP](references/api/http.md)。

不包含原始源码或定制内核二进制，不依赖线上 AI 密钥。用标准 Lua 写法优先；解说定制语法兼容性见手册。

另见：[使用 AI 开发技能](references/guides/使用AI开发技能.md)。

接口精确查询：`python scripts/lookup.py --class com.androlua.LuaEditor`；`python scripts/lookup.py --inherited LuaActivityX.setContentView`；`python scripts/lookup.py --fields LuaBitmapDrawable`；`python scripts/check_click.py click.json`（只检查 JSON 等价表，不执行任何点击）。
