# 公开但默认不作为业务 API 的类

public 声明不等于宿主开放的稳定 Lua 开发接口。本文件帮助 AI 排除误用；具体声明仍可在类目录查看，不需要复制原始实现。

| 类/类别 | 处理原则 |
|---|---|
| LuaAssetLoader / LuaPrint / JavaFunction | Lua 包加载与输出桥接，宿主已初始化；用 `require`、普通 `print`、宿主反馈，不自行替换底层加载器 |
| LuaDexClassLoader / LuaDexLoader / LuaEnhancer | 动态类加载/代理增强；不用于从未知来源加载代码，不用来绕过宿主限制或反射私有方法。常规需求用公开 Android/AndroLua 类型、`luajava.createProxy` |
| LuaLexer / LuaTokenTypes | Lua 词法器及 token 枚举，适合已核对的编辑器分析；不是完整语法检查或执行器。没有完整语法树保证，不自行执行输入字符串 |
| Rhino | 内置 JavaScript 辅助解释器类存在，但不等于解说插件以 JS 为入口；常规开发不使用 eval，不执行不可信脚本；插件、手势、工具、超级语音入口仍必须 Lua |
| util.RootUtil | 高风险系统命令/权限相关辅助。默认不使用，不向 AI 推荐提权、绕过授权或任意命令执行 |
| util.RSASecurity | 宿主加密/授权相关辅助；不操作解说账户/授权，不将声明视为通用安全密码协议 |
| 宿主组件、JNI 与线程内部类 | 不自行创建/替换宿主或 LuaState，不手动调用生命周期，不因 public 就修改进程级状态 |

真正需要编辑器、资源、文件或普通网络能力时，先使用分类手册中核对过的接口及模板。无足够证据的接口保留“仅声明”，提出最小设备验证，而不是猜测运行方式。
