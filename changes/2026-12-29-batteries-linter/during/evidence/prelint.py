import re,subprocess,sys
from pathlib import Path
for n,src in (("mathlib-mini","C:/Repos/mathlib-mini"),("se-theory-persistence","C:/Repos/se/se-theory/se-theory-persistence")):
    ws=Path("ws")/n
    drv="lint/MathlibMiniLint.lean" if n=="mathlib-mini" else "lint/SELint.lean"
    t=subprocess.run(["git","-C",src,"show","HEAD:"+drv],capture_output=True,encoding="utf-8").stdout
    if n=="mathlib-mini":
        i=t.index("import all "); t=t[:i]+"import all MathlibMini.Relation.Basic\n"+t[i:]
    (ws/drv).write_text(t,encoding="utf-8",newline="\n")
    c=ws/"CHANGELOG.md"; s=c.read_text(encoding="utf-8")
    s=re.sub(r"- \*\*Set-builder notation is scoped.*?(?=- Updated Mathlib)","",s,flags=re.S)
    s=re.sub(r"- Batteries stays at v4\.37\.0.*?The list of linters is unchanged\.\n","",s,flags=re.S)
    s=s.replace("  in `lint/`.\n","  in `lint/` (Batteries has no v4.37.1 tag).\n",1)
    c.write_text(s,encoding="utf-8",newline="\n")
