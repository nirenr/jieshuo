-- 由技能根目录运行。只测试纯 Lua 分支；无 Java/Android 真机模拟。
local speech={}
local current=nil
service={speak=function(s) speech[#speech+1]=s end,
  getFocusView=function() return current end,
  getText=function(n) return n.text end,
  getAllText=function() return "解说开发" end}
local function run(path) return assert(loadfile(path))() end
local function clear() speech={} end
node=nil;current=nil;clear();assert(run("assets/plugin/main.lua")==true);assert(#speech==1)
current={text="解说",isAccessibilityFocused=function() return true end}
clear();assert(run("assets/plugin/main.lua")==true);assert(speech[1]=="解说")
clear();assert(run("examples/focus-strict/main.lua")==true);assert(speech[1]=="解说")
current={text="根节点",isAccessibilityFocused=function() return false end}
clear();assert(run("examples/focus-strict/main.lua")==false);assert(#speech==1)
current=nil;clear();assert(run("assets/gesture/读出焦点.lua")==false);assert(#speech==0)
current={text="焦点"};clear();assert(run("assets/gesture/读出焦点.lua")==true);assert(speech[1]=="焦点")
cmd="无关口令";clear();assert(run("assets/voice/main.lua")==false);assert(#speech==0)
cmd="复述练习";clear();assert(run("assets/voice/main.lua")==true);assert(#speech==1)
cmd="复述练习 你好";clear();assert(run("assets/voice/main.lua")==true);assert(speech[1]=="你说的是，你好")
clear();assert(run("examples/page-preview/main.lua")==true);assert(speech[1]=="解说开发")
clear();assert(run("examples/http-preview/main.lua")==false);assert(#speech==1)
clear();assert(run("examples/ocr-preview/main.lua")==false);assert(#speech==1)
print("mock branches OK (not Android)")
