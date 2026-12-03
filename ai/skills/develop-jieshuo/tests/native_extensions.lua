-- 只运行本地纯 Lua 断言；不调用 Android/网络/解说 service。
assert(_VERSION == "Lua 5.3")
assert(utf8.len("解说开发") == 4)
assert(utf8.sub("解说开发", 1, 2) == "解说")
assert(utf8.remove("解说开发", 2) == "解")
assert(utf8.insert("解说", 2, "好") == "解好说")
assert(table.size({a=1,b=2}) == 2)
assert(table.find({a="yes"}, "yes") == "a")
local a = {a={1}}; local b = table.clone(a); b.a[1]=2
assert(a.a[1] == 1)
table.clear(b); assert(next(b) == nil)
local sum=0
for i=1,5 do
  if i==3 then continue end
  sum=sum+i
end
assert(sum==12)
local value=2
local out=""
switch value do
case 1 then out="one"
case 2,3 then out="two"
default out="other"
end
assert(out=="two")
local twice=lambda(x):x*2
assert(twice(3)==6)
if true
  assert(2 != 3 && !false || false)
end
local path = os.tmpname()
assert(io.saveall(path, "解说"))
assert(io.readall(path)=="解说")
assert(io.info(path).size==6)
assert(io.isdir(path)==false)
os.remove(path)
print("native extension assertions OK")
