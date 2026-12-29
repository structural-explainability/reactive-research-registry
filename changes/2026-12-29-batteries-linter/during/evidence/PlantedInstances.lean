import Batteries.Linter
open Lean Meta Batteries.Linter
/-- not a class -/
def b1 : Nat := 3
/-- unreachable argument -/
@[reducible] def b2 (n : Nat) (_h : n = 1) : Inhabited (Fin 2) := ⟨0⟩
run_meta do
  let add (n : Name) := instanceExtension.add { keys := #[.star], val := mkConst n, priority := 1, globalName? := n, attrKind := .global, synthOrder := #[] }
  add ``b1
  add ``b2
set_option debug.skipKernelTC true in
run_meta do
  let ty := mkApp3 (mkConst ``Eq [1]) (mkConst ``Nat) (mkConst ``True) (mkConst ``True)
  addDecl (.axiomDecl { name := `b3, levelParams := [], type := ty, isUnsafe := false })
#lint only impossibleInstance nonClassInstance checkType
