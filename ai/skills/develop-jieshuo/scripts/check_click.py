#!/usr/bin/env python3
"""Static lint of JSON arrays representing string-only Jieshuo click tables.
Never executes Lua, selectors, functions, network, coordinates or Android actions.
"""
import argparse,json,re,sys
from pathlib import Path

def lint(table):
    diagnostics=[]
    def add(level,path,msg):diagnostics.append({'level':level,'path':path,'message':msg})
    def selector(s,path,sequence):
        if not s.strip():add('error',path,'空选择器');return
        if len(s)>8192:add('warning',path,'步骤过长，检查自由文本或误拼代码')
        original=s
        if not sequence:
            if s.startswith(('<','?','[')) or re.search(r'[<>$]\d+$',s):add('error',path,'外层字符串不解析内层调度/方括号；顺序表再包一层')
        else:
            if s.startswith('?<'):add('error',path,'组合前缀应为 <?，不是 ?<')
            if s.startswith('<'):s=s[1:]
            if s.startswith('?'):s=s[1:]
            # Reflect documented order: strip last $ then > then < (if not at index 0).
            counters={}
            for sym in ('$','>','<'):
                i=s.rfind(sym)
                if i>0:
                    text=s[i+1:];s=s[:i]
                    if not re.fullmatch(r'[+-]?\d+',text):add('error',path,f'{sym} 后缀不是整数；执行器仍可能截断正文');continue
                    if len(text)>12:add('error',path,'计数或延时过大');continue
                    v=int(text);counters[sym]=v
                    if v<0 or (sym!='$' and v==0):add('error',path,f'{sym} 参数应为合理的'+('非负毫秒' if sym=='$' else '正整数'))
                    if v>(60000 if sym=='$' else 100):add('warning',path,f'{sym} 值较大；这是检查器建议上限，不是引擎硬限制')
            if '<' in counters and '>' in counters:add('warning',path,'重试和重复组合首轮失败不保证重试；参阅 schedule.md')
            if s.startswith('[') and s.endswith(']'):
                add('warning',path,'方括号可能注入手势或执行动作；先核对安全测试页面')
                try:arr=json.loads(s)
                except (ValueError,RecursionError):arr=None
                if isinstance(arr,list):
                    n=len(arr)
                    if n not in range(1,9):add('error',path,'数字数组只支持 1—8 项')
                    elif n in (4,7) and not isinstance(arr[-1],str):add('error',path,'4/7 项格式最后一项是条件字符串')
                    elif any(not isinstance(x,(int,float)) or isinstance(x,bool) for x in (arr[:-1] if n in (4,7) else arr)):add('error',path,'坐标/持续时间等必须为 JSON 数字')
        if not s: add('error',path,'调度解析后选择器为空')
        if s.startswith('%') and '(' in s and s.endswith(')'):add('warning',path,'动态表达式可能执行 Lua；默认不生成此写法')
        if '&&' in s:add('warning',path,'复杂 && 条件的过滤语义不保证；改用显式 Lua 检查')
        if original.startswith('<') and s.startswith(('%','>','[')):add('warning',path,'< 前缀不能阻止动作、启动应用或数字坐标的副作用')
    def candidate(t,path,depth):
        if depth>20:add('error',path,'嵌套深度超过检查器上限');return
        if not isinstance(t,list) or not t:add('error',path,'需要非空外层候选数组');return
        for i,v in enumerate(t,1):
            p=f'{path}[{i}]'
            if isinstance(v,str):selector(v,p,False)
            elif isinstance(v,list):steps(v,p,depth+1)
            else:add('error',p,'候选只能是字符串或顺序数组；JSON 不表示 Lua function/node')
    def steps(t,path,depth):
        if depth>20:add('error',path,'嵌套深度超过检查器上限');return
        if not t:add('error',path,'空顺序表不能启动');return
        for i,v in enumerate(t,1):
            p=f'{path}[{i}]'
            if isinstance(v,str):selector(v,p,True)
            elif isinstance(v,list):
                add('warning',p,'嵌套子候选的失败传播不是严格分支；回调可能继续父流程')
                candidate(v,p,depth+1)
            else:add('error',p,'不支持的步骤类型；函数元素须查 functions.md 手动核对')
    candidate(table,'$',0);return diagnostics

def main():
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('file',type=Path);p.add_argument('--json',action='store_true',dest='as_json');a=p.parse_args()
    if a.file.stat().st_size>1024*1024:p.error('JSON file exceeds 1 MiB lint limit')
    try:table=json.loads(a.file.read_text(encoding='utf-8'),parse_constant=lambda s: (_ for _ in ()).throw(ValueError('nonfinite number')))
    except (ValueError,RecursionError) as e:p.error(str(e))
    result=lint(table)
    if a.as_json:print(json.dumps(result,ensure_ascii=False,indent=2))
    else:
        for d in result:print(f"{d['level']}: {d['path']} {d['message']}")
        print('仅静态结构检查，非手机运行证明；JSON 不支持函数步骤。')
    return int(any(d['level']=='error' for d in result))
if __name__=='__main__':sys.exit(main())
