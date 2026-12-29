import Lean
import SE.Persistence
open Lean Meta
def kind : ConstantInfo → String
  | .thmInfo _ => "theorem" | .defnInfo _ => "def" | .inductInfo _ => "inductive"
  | .ctorInfo _ => "constructor" | .recInfo _ => "recursor" | .axiomInfo _ => "axiom" | _ => "other"
run_meta do
  let env ← getEnv
  let mut out := #[]
  for (n, i) in env.constants.toList do
    if (`SE.Persistence).isPrefixOf n && !n.isInternal then
      let t ← ppExpr i.type
      out := out.push s!"{n} | {kind i} | {(toString t).replace "\n" " "}"
  IO.FS.writeFile (← IO.getEnv "DUMP_OUT").get! ("\n".intercalate (out.qsort (· < ·)).toList ++ "\n")
