# 解说开发 Skill 2.1.0 服务器增量更新

目标站点：https://jieshuo.ltd/ai/。旧的链接保持不变，用户教程与首页无需替换。此包不包含 MCP 后端，不修改其服务配置，也不包含软件原始源码。

## 部署（上传到 ai/ 目录，不要再额外套一层目录）

1. 备份现有 `skills/develop-jieshuo/`、`skills/develop-jieshuo.zip`、`llms.txt`、`ai-reference.txt`、`ai-system-prompt.txt`、`ai-context/`。旧版本如有自定义资料先留存。
2. 将 `skills/develop-jieshuo/` 的旧目录移到非公开备份位置，以避免混杂旧文档。解压本 ZIP 到当前 `ai/` 目录，覆盖其余同名资料文件。不要删除原 `docs/`、首页 `index.html`、反代配置或 MCP 后端。
3. 清理 CDN/应用端缓存。检查 https://jieshuo.ltd/ai/skills/develop-jieshuo/SKILL.md 显示 JIESHUO-DEV-2.1.0，且下载包和新增文档可访问。可先在本机解压核验，再上传。
4. 原来分享的链接、提示词可以继续使用；已安装 Skill 的 AI 用户需下载/安装更新。旧 MCP 如固定扫描清单，需将 `references/click/`、`references/androlua/`、`references/api/bridge-details.md`、新示例及索引纳入检索白名单（本包不替换后端）。

## 重点内容

- com.androlua 及 util 的 60 个公开顶层类型和 21 个公开成员类型；com.luajava 16+1 个公开类型。含原其他解说专有类，合计 118 个类型、2547 条方法/构造、170 个字段。方法/构造重载分别计数，字段另计，不代表每个接口都是稳定 Lua API。
- 点击表分篇：[完整手册](https://jieshuo.ltd/ai/skills/develop-jieshuo/references/click/README.md)、[API 点击上下文](https://jieshuo.ltd/ai/ai-context/click.txt)。
- 内置类：[AndroLua](https://jieshuo.ltd/ai/skills/develop-jieshuo/references/androlua/README.md)、[类目录](https://jieshuo.ltd/ai/skills/develop-jieshuo/references/androlua/classes.md)。
- [AI 上下文清单](https://jieshuo.ltd/ai/ai-context/index.json)，旧 plugin/command/gesture/tool/voice/network/ocr/actions 文件名保持不变，增加 click 和 4 个 androlua-* 文件。
- 用户手册仍为普通用户教程；开发文档为 AI 的接口参考和原创示例。

## 验证边界

本次 23 个 Lua 文件通过同源定制内核语法检查；扩展断言、原模拟分支、20 项独立点击执行器控制流测试、静态 JSON 检查及 10 个包的生成验证通过。真机、真实 Java 桥接/选择器/坐标/权限等仍未测试；源码基线对应软件发行号未知。未直接修改或验证公网服务器。发布文件校验见技能目录 version.json（其 files 列表覆盖安装包内容，不含 manifest 本身与服务器专有 index.html）。
