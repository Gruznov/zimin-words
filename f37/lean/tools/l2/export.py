"""One preparation, two restartable independent kernel passes, then semantic readback."""
import json, os, re, sys, shutil
from pathlib import Path
HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/'kernel'))
from kernel import Verification, AXIOMS, PROJECT, sha256, write_json
from verify import compile_reference, has_literals, inputs, STREAMS
from roots_l2 import CURRENT, PLAN, TRIAL, ROOTS, DEFINITIONS, DATA
import statements, declaration_order, meaning, ordered_cover

if not __debug__:raise SystemExit('do not use -O')
def compare(folder, roots):
    meaning.CURRENT=roots
    result=meaning.compare(folder)
    assert set(result['roots'])==set(roots)
    return result

def streams(folder):
    return inputs(folder/rep/(stem+'.ndjson') for rep in ('raw','checked') for stem in STREAMS)

def prepare(out, mode):
    v=Verification(Path(os.environ['ZIMIN_KERNEL_TOOLS']),out)
    v.controls()
    pilot=mode=='pilot'
    roots=CURRENT+TRIAL if pilot else ROOTS
    module='ZiminF37.Lower.Calibration' if pilot else 'ZiminF37.L2'
    raw,checked=out/'raw',out/'checked'
    raw.mkdir()
    checked.mkdir()
    def reference(wrong=False):
        d=out/('wrong-objects' if wrong else 'reference-objects')
        search=compile_reference(v,d,wrong_length=wrong)
        path=d/'LowerReference.lean'
        if pilot:
            path.write_text('import PilotReference\nnamespace ZiminF37.Lower\n'+
                ''.join(f'axiom span{i:04d}_{i+4:04d} : coveredStarts anchor 2048 {512*i} (witness.drop {512*i}) = true\n'
                        for i in [2,1694,3385])+'end ZiminF37.Lower\n')
        else:shutil.copyfile(PROJECT/'spec/LowerReference.lean',path)
        v.run('compile-lower-ref',[v.lean,'-j1','-s','262144','-R',d,'-o',path.with_suffix('.olean'),path],
              search_path=search,cwd=d)
        return search
    ref=reference()
    v.export_file('plan','L1Reference',PLAN,raw/'plan.ndjson',ref)
    v.run('types',v.python('meaning.py','plan',raw/'plan.ndjson'),output=out/'plan.json')
    names=roots+DEFINITIONS
    v.export_file('reference','LowerReference',['id',*names],raw/'reference.ndjson',ref)
    v.export_file('proof',module,names,raw/'full.ndjson',v.proof_path)
    v.export_file('axioms','Init',AXIOMS,raw/'axioms.ndjson',v.init_path)
    prim=v.run('primitives',v.python('meaning.py','primitives',raw/'full.ndjson')).read_text().split()
    assert prim
    v.export_file('core','Init',prim,raw/'primitives.ndjson',v.init_path)
    for stem in STREAMS:
        left,right=[d/(stem+'.ndjson') for d in (raw,checked)]
        if has_literals(left):
            v.run('convert-'+stem,v.python('constructors.py',left,right))
            v.run('equiv-'+stem,v.python('equivalence.py',left,right))
        else:os.link(left,right)
    v.run('structural',v.python('literal_equivalence.py',raw/'full.ndjson',checked/'full.ndjson'),
          output=out/'equivalence.json')
    for d in [raw,checked]:
        result=compare(d,roots)
        write_json(out/(d.name+'-pre.json'),result)
        write_json(d/'full.nanoda.json',dict(export_file_path='full.ndjson',num_threads=1,
            stack_size_bytes=256*1024**2,permitted_axioms=AXIOMS,unpermitted_axiom_hard_error=True,
            unsafe_permit_all_axioms=False,nat_extension=True,string_extension=d==raw,
            print_success_message=True,print_axioms=True,pp_to_stdout=True))
    assert not has_literals(checked/'full.ndjson')
    # Two distinct mutations: the real length and a still-open type in the isolated plan.
    bad=out/'negative'
    bad.mkdir()
    for stem in ['full','primitives','axioms']:os.link(raw/(stem+'.ndjson'),bad/(stem+'.ndjson'))
    v.export_file('wrong-length','LowerReference',['id',*names],bad/'reference.ndjson',reference(True))
    try:compare(bad,roots)
    except ValueError as exc:assert 'Actual theorem type differs: ZiminF37.witness_length' in str(exc),exc
    else:raise ValueError('wrong length accepted')
    d=out/'threshold'
    d.mkdir()
    search=str(d)+os.pathsep+v.package_path
    target=d/'L1Reference.lean'
    src=(PROJECT/'spec/L1Reference.lean').read_text()
    before='UnavoidableAt N ↔ 1735693 ≤ N'
    assert src.count(' '+before)==1
    target.write_text(src.replace(' '+before,' '+before.replace('1735693','1735692')))
    v.run('wrong-threshold',[v.lean,'-j1','-s','262144','-R',d,'-o',target.with_suffix('.olean'),target],
          search_path=search,cwd=d)
    v.export_file('altered-plan','L1Reference',PLAN,d/'plan.ndjson',search)
    alt=json.loads(v.run('altered-types',v.python('meaning.py','plan',d/'plan.ndjson')).read_text())
    plan=json.loads((out/'plan.json').read_text())
    assert [n for n in plan if plan[n]!=alt[n]]==['ZiminF37.unavoidableAt_iff']
    write_json(out/'mutations.json',dict(length='rejected',threshold='rejected',changed=alt))
    write_json(out/'streams.json',streams(out))

def verify_log(out,rep,log):
    rec=json.loads((out/(rep+'-pre.json')).read_text())
    data=log.read_text()
    assert re.findall(r'^Checked (\d+) declarations with no errors$',data,re.M)==[str(rec['counts']['declarations'])]
    assert sorted(re.findall(r'^axiom ([A-Za-z0-9_.]+?)(?:\.\{|[ {])',data,re.M))==sorted(rec['axioms'])
    assert rec['stream_sha256']==sha256(out/rep/'full.ndjson')

def finish(dest,mode,out,dump):
    dest.mkdir()
    expected=json.loads((out/'streams.json').read_text())
    assert expected==streams(out)
    v=Verification(Path(os.environ['ZIMIN_KERNEL_TOOLS']),dest)
    src=PROJECT.parent/'phase-01-last/candidate/witness.txt'
    reports={}
    for rep in ('raw','checked'):
        folder=out/rep
        path=folder/'full.ndjson'
        post=compare(folder,CURRENT+TRIAL if mode=='pilot' else ROOTS)
        assert post==json.loads((out/(rep+'-pre.json')).read_text())
        write_json(dest/(rep+'-post.json'),post)
        recovered=dest/(rep+'.ascii')
        v.run('recover-'+rep,v.python('recover.py',path,src,recovered),output=dest/(rep+'-data.json'))
        assert recovered.read_bytes()==src.read_bytes()
        assert recovered.with_suffix('.pages').read_bytes()==(dump/'table.pages').read_bytes()
        v.run('readback-'+rep,[sys.executable,'-I','-B',PROJECT.parent/'review-lean-l1/readback.py',
               path,src,dump/'table.pages'],output=dest/(rep+'-readback.json'))
        reports[rep]=ordered_cover.inspect(path,mode)
        assert reports[rep]['sha256']==post['stream_sha256']
    assert dict(reports['raw'],sha256=None)==dict(reports['checked'],sha256=None)
    assert streams(out)==expected
    write_json(dest/'cover.json',reports)

if __name__=='__main__':
    op,mode=sys.argv[1:3]
    assert mode in ('pilot','full')
    if op=='prepare':prepare(Path(sys.argv[3]),mode)
    elif op=='finish':finish(*[Path(sys.argv[3]),mode,Path(sys.argv[4]),Path(sys.argv[5])])
    elif op=='log':verify_log(Path(sys.argv[3]),sys.argv[4],Path(sys.argv[5]))
    else:raise SystemExit(op)
