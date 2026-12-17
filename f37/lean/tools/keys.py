import sys
from pathlib import Path
word=Path(sys.argv[1]).read_bytes()
seen=set()
for i,c in enumerate(word):
    j=word.find(c,i+2)
    if j<0:
        assert i>=1735678
        continue
    b=word[i:j+1]
    if b not in seen:
        print(b.decode('ascii'),i)
        seen.add(b)
assert len(seen)==1032687
