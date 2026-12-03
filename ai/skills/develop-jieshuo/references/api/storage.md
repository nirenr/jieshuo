# 文件、存储、配置与资源

## 共享数据（行为核对）

`service.getSharedData(key[,default])`、`activity.getSharedData(key[,default])`、`ctx.setSharedData(key,value)`。这是一套宿主共享数据，不是插件私有命名空间，必须使用独特键前缀（如 `example.counter.v1.count`）。支持 String、Boolean、Integer、Long、Float、字符串集合；LuaTable 走字符串集合转换，不是任意 Lua 表序列化；Double 可能不受支持。为避免数值桥接歧义，存字符串并使用 tonumber。nil 删除指定键；不要删除他人的键。返回 true 表示接受写入（apply 异步），不是磁盘事务保证。共享首选项不适合作密钥保险箱。`getGlobalData()` 是进程共享 Map，不是持久化数据或插件私有状态。

```lua
local key="example.counter.v1.count"
local count=tonumber(activity.getSharedData(key,"0")) or 0
local saved=activity.setSharedData(key,tostring(count+1))
if not saved then
  -- 通过当前工具的 UI 提示保存失败
end
```

## 路径

| 调用 | 含义 |
|---|---|
| `activity.getLuaDir()` | 工具项目目录 |
| `activity.getLuaPath()` | 工具入口 |
| `service.getLuaDir()` | 服务 Lua 根目录，不等于当前插件目录 |
| `ctx.getLuaPath(path)` / `getLuaPath(dir,name)` | 宿主拼接路径重载 |
| `ctx.getLuaExtDir([name])` / `getLuaExtPath(...)` | 外部配置目录与路径，Android 权限/分区存储限制仍适用 |
| `activity.getLocalDir()` | 宿主本地目录；不是自动隔离每个插件 |

若要保存插件资源，优先用户指定项目路径或由宿主确认的目录；不要假设当前工作目录或固定 `/sdcard/` 路径。`luajava.luadir`、`luajava.luapath` 的存在和语义随运行入口变化，不使用未核实路径覆盖数据。项目内资源可用相对导入；外部导入使用软件已有资源管理功能。

## 文件 IO

```lua
local function read_text(path)
  local f,err=io.open(path,"rb")
  if not f then return nil,err end
  local data=f:read("*a")
  f:close()
  return data
end
```

定制 `io.readall/saveall/info/isdir/mkdir/ls/dir` 见 [Lua 扩展](lua-extensions.md)。大文件要分块、限制大小。覆盖前备份，写失败保留原文件；下载/解压路径防止 `..`、绝对路径和符号链接越界。`java.io.File`、`com.androlua.LuaUtil`、`ZipUtil` 有文件操作候选签名，索引不是无条件的安全解压 API。建议离线打包助手，不在运行插件时批量解压未知文件。仅操作用户授权的文件，不读取账户、密钥、他人消息或无关目录。不要把本机配置/日志上传到未授权服务器。
