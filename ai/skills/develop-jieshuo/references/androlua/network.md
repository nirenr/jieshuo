# Http、下载与 Socket

`com.androlua.Http` 的静态重载、回调和返回值见 [HTTP 专章](../api/http.md) 与 [声明索引](../index/Http.md)。本快照 HTTP 实现的 TLS 证书/主机名验证存在安全限制，不用它传真实密钥或敏感数据，不依赖它执行远程脚本。实际请求使用明确授权的服务和可靠 TLS 方案，默认不联网的练习优先。

## Download

`Download(Context)` 是 Android DownloadManager 的包装；适合经用户明确确认的文件下载。`setUrl`、`setFilePath`（实现中保存的是目标文件名）、`setDestinationDir`（公有下载目录相对目录）、`setMimeType` 等属性。`start()` 无参在本快照是空实现。`start(url,destinationDir,filename,message)` 会创建让用户确认/填写文件名的对话框；destinationDir 非 null 的传参并不能保证设置内部目录，若确实使用该类，先核对 `setDestinationDir` 和设备存储权限。`start(boolean isWifi)` 返回 DownloadManager ID，Wi-Fi 选项限制网络；不是文件完成状态。该路径可能删除同名已有文件，**不得用未确认的文件名覆盖用户数据**。优先唯一的新文件名与确认流程；先查询已有文件。

`setOnDownloadCompleteListener` 的 Java 接口为 `com.androlua.Download$OnDownloadCompleteListener`，回调 `onDownloadComplete(fileName,mimetype)`；本快照按广播 ID 回调，没有核实下载成功状态；必须验证文件、下载状态、校验值，不在回调自动安装或执行文件。该包装未提供完整注销/取消生命周期接口；长期反复使用或复杂下载优先经过验证的系统 DownloadManager 方案。

## LuaClient / LuaServer

两类是基于 Java Socket 的按行通信，不是 HTTP/MCP，也不自带 TLS、鉴权或安全协议。

| 类/方法 | 行为 |
|---|---|
| `LuaClient([LuaContext])` | 传宿主可登记清理；无参不登记 |
| `client.start(host,port)` | 建立连接并创建读行线程，boolean 仅表示启动结果；可能阻塞调用线程，禁止在 UI 线程做远程连接 |
| `client.write(text)` / `newLine()` / `flush()` | 写入缓冲；newLine 会换行并 flush，返回 boolean；不是对端确认 |
| `client.stop()` / `gc()` | 关闭 socket，内部引用未重置；重新连接新建实例，勿假定同一实例可重启 |
| `LuaServer([LuaContext])` / `start(port)` | 监听端口并启动接受线程，非默认环回限定；不用于直接公开公网 |
| `server.stop()` / `gc()` | 停止监听，已连接子 socket 不保证全部关闭，独立管理授权连接 |

两个 `OnReadLineListener` 接口接 `(clientOrServer, socketThread, line)`。第二个参数是非公开内部类实例，不能把它当公开 SocketThread 构造器；回调运行于读行线程。网络输入只当数据，不能执行/反射/打开插件；限制行长和会话资源；对未授权服务不连接、不暴露端口。因为缺少内建 TLS/认证、取消和线程完整测试，不提供公开网络可直接运行的示例。开发普通 HTTP 工具优先经过审核的网络方案。
