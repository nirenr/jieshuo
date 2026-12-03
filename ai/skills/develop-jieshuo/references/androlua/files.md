# 文件、压缩包和资源辅助

使用本项目明确授权的路径、文件与数据；优先 [存储](../api/storage.md) 中经过核对的 `io` 与宿主目录入口。`LuaUtil` 是静态辅助类，必须明确 `import "com.androlua.LuaUtil"`，不假定 `util` 是全局对象。

| API | 参数与限制 |
|---|---|
| `LuaUtil.readAll(String path)` | 返回字符串；路径为空、不存在或读取异常可能返回空串，不能区分合法空文件与失败 |
| `LuaUtil.save(path,text)` | void，尝试创建父目录并写入；内部捕获异常，无成功布尔值；检查目录权限并回读确认，不覆盖用户数据 |
| `LuaUtil.readAsset(context,name)` | byte[]，资产名称与宿主 APK 资源有关，不是任意绝对路径；可能抛出 IOException |
| `LuaUtil.readAll(InputStream)` | byte[]，与 String 路径重载不同；注意文件大小与关闭资源 |
| `LuaUtil.readZip(path,entry)` | byte[]，读取特定条目；只读取可信包、限制数据大小 |
| `LuaUtil.getFileMD5(path/File/InputStream)`、`getFileSha1(...)` | 文件摘要辅助，适用于校验非安全用途；MD5/SHA1 不能保证签名真实性 |
| `LuaUtil.zip(...)` / `unZip(...)` | 多种重载，压缩目标是目录还是文件需看参数，不能作为解说 PPK/XPK/VPK 格式保证 |

两套 `ZipUtil`：`com.androlua.ZipUtil` 转发 LuaUtil 的 zip/unZip；`com.androlua.util.ZipUtil` 独立实现，除 String 路径之外还含 File 解压、copy、append 等方法。使用全限定类名。`LuaUtil.unZip` 本快照按 ZIP 条目名称直接拼输出路径，未完整验证规范化路径和越界；**不对外部未知压缩包直接解压**。用受限、验证 canonical 路径、禁止越界和符号链接、限制总解压大小的方案；项目打包优先本技能 `scripts/project.py`（仅离线构造已知文件）。

`rmDir`、`rmFile`、`rename` 等可改变或删除用户数据，默认不自动调用。`readApkFile`、屏幕捕获、设备标识、检查权限等辅助方法仅按明确授权用途处理，不扫描私有文件、获取不必要标识或绕过权限。
