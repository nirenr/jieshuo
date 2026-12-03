#!/usr/bin/env python3
"""Read local public declaration indices; no code execution or network."""
import argparse, json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[1]

def search(query, class_mode=False, fields=False, inherited=False):
    index=json.loads((ROOT/'api-index.json').read_text(encoding='utf-8'))
    query=query.replace('$','.')
    owner,sep,name=query.rpartition('.')
    if not sep: name=query
    def matches(c,q):
        return c['class']==q or c['class'].endswith('.'+q)
    if class_mode or fields:
        seeds=[c for c in index['classes'] if matches(c,query)]
    else:
        seeds=[c for c in index['classes'] if (not owner or matches(c,owner))]
    candidates=[]; seen=set()
    def add(c):
        if c['class'] in seen:return
        seen.add(c['class']);candidates.append(c)
        if inherited and c.get('extends'):
            base=c['extends'].split('<')[0].strip()
            # Only uniquely identifiable indexed parents; no inference about Android SDK.
            parents=[x for x in index['classes'] if matches(x,base)]
            same=[x for x in parents if x['class'].rsplit('.',1)[0]==c['class'].rsplit('.',1)[0]]
            if len(same)==1:add(same[0])
            elif len(parents)==1:add(parents[0])
    for c in seeds:add(c)
    results=[]
    for c in candidates:
        if not (class_mode or fields) and not any(m['name']==name for m in c['methods']):continue
        p=(ROOT/c['json']).resolve()
        if not p.is_relative_to(ROOT/'references/index'):raise ValueError('Invalid shard')
        d=json.loads(p.read_text(encoding='utf-8'))
        if class_mode or fields:
            results.append({'class':c['class'],'extends':d.get('extends',''),'kind':d.get('kind','type'),'reference':c.get('class_reference'),'methods':[] if fields else d['methods'],'fields':d.get('fields',[]),'status':'declarations-not-runtime-guarantee'})
        else:
            results.extend({'class':c['class'],'class_reference':c.get('class_reference'),**m} for m in d['methods'] if m['name']==name)
    return results

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('query',help='method, Class.method, fully qualified Class.method, or class name with --class/--fields')
    mode=p.add_mutually_exclusive_group();mode.add_argument('--class',dest='class_mode',action='store_true');mode.add_argument('--fields',action='store_true')
    p.add_argument('--inherited',action='store_true',help='Also look in uniquely identifiable indexed parents; not all Android SDK')
    p.add_argument('--json',dest='as_json',action='store_true')
    a=p.parse_args();results=search(a.query,a.class_mode,a.fields,a.inherited)
    if a.as_json:print(json.dumps(results,ensure_ascii=False,indent=2));return
    print('公开声明，仅供核对；不是可调用 API 保证。')
    if not results: print('无匹配；检查完整类名或父类，不猜测接口。')
    for r in results:
        if a.class_mode or a.fields:
            print(r['class'],'extends',r['extends'] or '—','reference:',r['reference'])
            for f in r['fields']:print('  FIELD',f['name'],f['type'],f.get('modifiers',''))
            for m in r['methods']:print(' ',('static ' if m['static'] else '')+f"{m['name']}({m['parameters']}) -> {m['return'] or 'constructor'} [{m['status']}]")
        else:print(f"{r['class']}.{r['name']}({r['parameters']}) -> {r['return'] or 'constructor'} [{r['status']}] {r.get('reference',r.get('class_reference',''))}")
if __name__=='__main__':main()
