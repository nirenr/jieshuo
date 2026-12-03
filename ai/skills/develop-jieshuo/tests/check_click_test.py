from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from check_click import lint
from lookup import search

def errs(t):return [d for d in lint(t) if d['level']=='error']
assert not errs([["%朗读/开始$500","<?搜索#1>3$300"]])
assert errs(["搜索>3$300"])
assert errs([[]]) and errs([["%朗读/开始",[]]])
assert errs([["?<搜索"]]) and errs([["搜索$abc"]])
assert errs([["[0.5,0.5,2,1]"]])
assert any(d['level']=='warning' for d in lint([["搜索<3>5$500"]]))
assert len(search('ZipUtil',class_mode=True))==2
assert search('com.androlua.LuaActivityX.setContentView',inherited=True)
assert search('com.androlua.Ticker$OnTickListener.onTick')
assert search('LuaBitmapDrawable',fields=True)[0]['fields']
print('Static JSON lint and index tests passed.')
