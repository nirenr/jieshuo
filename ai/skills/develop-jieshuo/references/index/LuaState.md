# LuaState — 公开声明索引

Java 全名：`com.luajava.LuaState`。类型：class。本类直接声明 **138** 条方法/构造，公开字段 **34** 条。

分类参考：[使用说明](../api/bridge-details.md)。识别/排错用声明；不直接操作桥接内核、宿主、敏感配置或动态加载入口。 Android 真机未测。

| 声明 | 返回类型 | 类型及标记 |
|---|---|---|
| `close()` | `void` | 实例；仅声明 |
| `isClosed()` | `boolean` | 实例；仅声明 |
| `getPointer()` | `long` | 实例；仅声明 |
| `pushContext(com.androlua.LuaContext context)` | `void` | 实例；仅声明 |
| `getContext()` | `com.androlua.LuaContext` | 实例；仅声明 |
| `_setCpu(int idx)` | `void` | 静态 / JNI 内部；仅声明 |
| `newThread()` | `LuaState` | 实例；仅声明 |
| `getTop()` | `int` | 实例；仅声明 |
| `setTop(int idx)` | `void` | 实例；仅声明 |
| `pushValue(int idx)` | `void` | 实例；仅声明 |
| `rotate(int idx, int n)` | `void` | 实例；仅声明 |
| `copy(int fromidx, int toidx)` | `void` | 实例；仅声明 |
| `remove(int idx)` | `void` | 实例；仅声明 |
| `insert(int idx)` | `void` | 实例；仅声明 |
| `replace(int idx)` | `void` | 实例；仅声明 |
| `checkStack(int sz)` | `int` | 实例；仅声明 |
| `xmove(LuaState to, int n)` | `void` | 实例；仅声明 |
| `isNumber(int idx)` | `boolean` | 实例；仅声明 |
| `isInteger(int idx)` | `boolean` | 实例；仅声明 |
| `isString(int idx)` | `boolean` | 实例；仅声明 |
| `isFunction(int idx)` | `boolean` | 实例；仅声明 |
| `isCFunction(int idx)` | `boolean` | 实例；仅声明 |
| `isUserdata(int idx)` | `boolean` | 实例；仅声明 |
| `isTable(int idx)` | `boolean` | 实例；仅声明 |
| `isBoolean(int idx)` | `boolean` | 实例；仅声明 |
| `isNil(int idx)` | `boolean` | 实例；仅声明 |
| `isThread(int idx)` | `boolean` | 实例；仅声明 |
| `isNone(int idx)` | `boolean` | 实例；仅声明 |
| `isNoneOrNil(int idx)` | `boolean` | 实例；仅声明 |
| `type(int idx)` | `int` | 实例；仅声明 |
| `typeName(int tp)` | `String` | 实例；仅声明 |
| `equal(int idx1, int idx2)` | `int` | 实例；仅声明 |
| `compare(int idx1, int idx2, int op)` | `int` | 实例；仅声明 |
| `rawequal(int idx1, int idx2)` | `int` | 实例；仅声明 |
| `lessThan(int idx1, int idx2)` | `int` | 实例；仅声明 |
| `toNumber(int idx)` | `double` | 实例；仅声明 |
| `toInteger(int idx)` | `long` | 实例；仅声明 |
| `toBoolean(int idx)` | `boolean` | 实例；仅声明 |
| `toString(int idx)` | `String` | 实例；仅声明 |
| `toBuffer(int idx)` | `byte[]` | 实例；仅声明 |
| `strLen(int idx)` | `int` | 实例；仅声明 |
| `objLen(int idx)` | `int` | 实例；仅声明 |
| `rawLen(int idx)` | `int` | 实例；仅声明 |
| `toThread(int idx)` | `LuaState` | 实例；仅声明 |
| `pushNil()` | `void` | 实例；仅声明 |
| `pushNumber(double db)` | `void` | 实例；仅声明 |
| `pushInteger(long integer)` | `void` | 实例；仅声明 |
| `pushString(String str)` | `void` | 实例；仅声明 |
| `pushString(byte[] bytes)` | `void` | 实例；仅声明 |
| `pushBoolean(boolean bool)` | `void` | 实例；仅声明 |
| `getTable(int idx)` | `int` | 实例；仅声明 |
| `getField(int idx, String k)` | `int` | 实例；仅声明 |
| `getI(int idx, long n)` | `int` | 实例；仅声明 |
| `rawGet(int idx)` | `int` | 实例；仅声明 |
| `rawGetI(int idx, long n)` | `int` | 实例；仅声明 |
| `createTable(int narr, int nrec)` | `void` | 实例；仅声明 |
| `newTable()` | `void` | 实例；仅声明 |
| `getMetaTable(int idx)` | `int` | 实例；仅声明 |
| `getUserValue(int idx)` | `int` | 实例；仅声明 |
| `setTable(int idx)` | `void` | 实例；仅声明 |
| `setField(int idx, String k)` | `void` | 实例；仅声明 |
| `setI(int idx, long n)` | `void` | 实例；仅声明 |
| `rawSet(int idx)` | `void` | 实例；仅声明 |
| `rawSetI(int idx, long n)` | `void` | 实例；仅声明 |
| `setMetaTable(int idx)` | `int` | 实例；仅声明 |
| `setUserValue(int idx)` | `void` | 实例；仅声明 |
| `call(int nArgs, int nResults)` | `void` | 实例；仅声明 |
| `pcall(int nArgs, int nResults, int errFunc)` | `int` | 实例；仅声明 |
| `yield(int nResults)` | `int` | 实例；仅声明 |
| `resume(LuaState from, int nArgs)` | `int` | 实例；仅声明 |
| `status()` | `int` | 实例；仅声明 |
| `isYieldable()` | `int` | 实例；仅声明 |
| `gc(int what, int data)` | `int` | 实例；仅声明 |
| `next(int idx)` | `int` | 实例；仅声明 |
| `error()` | `int` | 实例；仅声明 |
| `concat(int n)` | `void` | 实例；仅声明 |
| `LdoFile(String fileName)` | `int` | 实例；仅声明 |
| `LdoString(String str)` | `int` | 实例；仅声明 |
| `LgetMetaField(int obj, String e)` | `int` | 实例；仅声明 |
| `LcallMeta(int obj, String e)` | `int` | 实例；仅声明 |
| `LargError(int numArg, String extraMsg)` | `int` | 实例；仅声明 |
| `LcheckString(int numArg)` | `String` | 实例；仅声明 |
| `LoptString(int numArg, String def)` | `String` | 实例；仅声明 |
| `LcheckNumber(int numArg)` | `double` | 实例；仅声明 |
| `LoptNumber(int numArg, double def)` | `double` | 实例；仅声明 |
| `LcheckInteger(int numArg)` | `int` | 实例；仅声明 |
| `LoptInteger(int numArg, int def)` | `int` | 实例；仅声明 |
| `LcheckStack(int sz, String msg)` | `void` | 实例；仅声明 |
| `LcheckType(int nArg, int t)` | `void` | 实例；仅声明 |
| `LcheckAny(int nArg)` | `void` | 实例；仅声明 |
| `LnewMetatable(String tName)` | `int` | 实例；仅声明 |
| `LgetMetatable(String tName)` | `void` | 实例；仅声明 |
| `Lwhere(int lvl)` | `void` | 实例；仅声明 |
| `Lref(int t)` | `int` | 实例；仅声明 |
| `LunRef(int t, int ref)` | `void` | 实例；仅声明 |
| `LloadFile(String fileName)` | `int` | 实例；仅声明 |
| `LloadString(String s)` | `int` | 实例；仅声明 |
| `LloadBuffer(byte[] buff, String name)` | `int` | 实例；仅声明 |
| `Lgsub(String s, String p, String r)` | `String` | 实例；仅声明 |
| `getUpValue(int funcindex, int n)` | `String` | 实例；仅声明 |
| `setUpValue(int funcindex, int n)` | `String` | 实例；仅声明 |
| `dump(int funcindex)` | `byte[]` | 实例；仅声明 |
| `LtoString(int idx)` | `String` | 实例；仅声明 |
| `pop(int n)` | `void` | 实例；仅声明 |
| `pushGlobalTable()` | `void` | 实例；仅声明 |
| `getGlobal(String global)` | `int` | 实例；仅声明 |
| `setGlobal(String name)` | `void` | 实例；仅声明 |
| `openBase()` | `void` | 实例；仅声明 |
| `openTable()` | `void` | 实例；仅声明 |
| `openIo()` | `void` | 实例；仅声明 |
| `openOs()` | `void` | 实例；仅声明 |
| `openString()` | `void` | 实例；仅声明 |
| `openMath()` | `void` | 实例；仅声明 |
| `openDebug()` | `void` | 实例；仅声明 |
| `openPackage()` | `void` | 实例；仅声明 |
| `openLibs()` | `void` | 实例；仅声明 |
| `checkVip()` | `void` | 实例；仅声明 |
| `openLuajava()` | `void` | 实例；仅声明 |
| `getObjectFromUserdata(int idx)` | `Object` | 实例；仅声明 |
| `isObject(int idx)` | `boolean` | 实例；仅声明 |
| `pushJavaObject(int idx, Object obj)` | `void` | 实例；仅声明 |
| `getJavaObject(int i)` | `Object` | 实例；仅声明 |
| `removeJavaObject(int i)` | `Object` | 实例；仅声明 |
| `pushJavaObject(Object obj)` | `void` | 实例；仅声明 |
| `pushJavaFunction(JavaFunction func)` | `void` | 实例；仅声明 |
| `isJavaFunction(int idx)` | `boolean` | 实例；仅声明 |
| `pushObjectValue(Object obj)` | `void` | 实例；仅声明 |
| `toJavaObject(int idx)` | `Object` | 实例；仅声明 |
| `getLuaObject(String globalName)` | `LuaObject` | 实例；仅声明 |
| `getLuaObject(LuaObject parent, String name)` | `LuaObject` | 实例；仅声明 |
| `getLuaObject(LuaObject parent, Number name)` | `LuaObject` | 实例；仅声明 |
| `getLuaObject(LuaObject parent, LuaObject name)` | `LuaObject` | 实例；仅声明 |
| `getLuaObject(int index)` | `LuaObject` | 实例；仅声明 |
| `convertLuaNumber(Double db, Class<?> retType)` | `Number` | 静态；仅声明 |
| `convertLuaNumber(Long lg, Class<?> retType)` | `Number` | 静态；仅声明 |
| `pushPrimitive()` | `void` | 实例；仅声明 |
| `getFunction(String name)` | `LuaFunction` | 实例；仅声明 |
| `getFunction(int idx)` | `LuaFunction` | 实例；仅声明 |

## 公开字段（仅声明）

不发布字段初始值；不修改宿主或内部状态。

| 字段 | 类型 | 修饰 |
|---|---|---|
| `LUAI_MAXSTACK` | `int` | final public static |
| `LUA_REGISTRYINDEX` | `int` | final public static |
| `LUA_RIDX_MAINTHREAD` | `int` | final public static |
| `LUA_RIDX_GLOBALS` | `int` | final public static |
| `LUA_RIDX_LAST` | `int` | final public static |
| `LUA_TNONE` | `int` | final public static |
| `LUA_TNIL` | `int` | final public static |
| `LUA_TBOOLEAN` | `int` | final public static |
| `LUA_TLIGHTUSERDATA` | `int` | final public static |
| `LUA_TNUMBER` | `int` | final public static |
| `LUA_TSTRING` | `int` | final public static |
| `LUA_TTABLE` | `int` | final public static |
| `LUA_TFUNCTION` | `int` | final public static |
| `LUA_TUSERDATA` | `int` | final public static |
| `LUA_TTHREAD` | `int` | final public static |
| `LUA_TINTEGER` | `int` | final public static |
| `LUA_MULTRET` | `int` | final public static |
| `LUA_YIELD` | `int` | final public static |
| `LUA_ERRRUN` | `int` | final public static |
| `LUA_ERRSYNTAX` | `int` | final public static |
| `LUA_ERRMEM` | `int` | final public static |
| `LUA_ERRGCMM` | `int` | final public static |
| `LUA_ERRERR` | `int` | final public static |
| `LUA_OPEQ` | `int` | final public static |
| `LUA_OPLT` | `int` | final public static |
| `LUA_OPLE` | `int` | final public static |
| `LUA_GCSTOP` | `int` | final public static |
| `LUA_GCRESTART` | `int` | final public static |
| `LUA_GCCOLLECT` | `int` | final public static |
| `LUA_GCCOUNT` | `int` | final public static |
| `LUA_GCCOUNTB` | `int` | final public static |
| `LUA_GCSTEP` | `int` | final public static |
| `LUA_GCSETPAUSE` | `int` | final public static |
| `LUA_GCSETSTEPMUL` | `int` | final public static |
