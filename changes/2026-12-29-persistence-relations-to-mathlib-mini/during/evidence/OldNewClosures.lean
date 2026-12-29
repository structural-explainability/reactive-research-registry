/-
Copyright (c) 2026 Denise M. Case. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Denise M. Case
-/
import SE.Persistence
import MathlibMini.Relation

/-!
# Persistence's closures and Mathlib Mini's relate the same pairs

`SE.Persistence.Reach`, `SE.Persistence.Generated`, and
`SE.Persistence.SymmStep` are the definitions of Persistence v0.10.0, before
they are replaced. For every type `C` and every relation `r` on it, each one
relates exactly the same pairs as its counterpart in `MathlibMini.Relation`.
-/

set_option autoImplicit false

open MathlibMini.Relation

variable {C : Type}

theorem reach_iff_reflTransGen (r : C → C → Prop) (x y : C) :
    SE.Persistence.Reach r x y ↔ ReflTransGen r x y := by
  constructor
  · intro h
    induction h with
    | refl => exact .refl
    | tail _ hr ih => exact ih.tail hr
  · intro h
    induction h with
    | refl => exact .refl
    | tail _ hr ih => exact ih.tail hr

theorem generated_iff_eqvGen (r : C → C → Prop) (x y : C) :
    SE.Persistence.Generated r x y ↔ EqvGen r x y := by
  constructor
  · intro h
    induction h with
    | rel hxy => exact .rel _ _ hxy
    | refl x => exact .refl x
    | symm _ ih => exact .symm _ _ ih
    | trans _ _ ih1 ih2 => exact .trans _ _ _ ih1 ih2
  · intro h
    induction h with
    | rel _ _ hxy => exact .rel hxy
    | refl x => exact .refl x
    | symm _ _ _ ih => exact .symm ih
    | trans _ _ _ _ _ ih1 ih2 => exact .trans ih1 ih2

theorem symmStep_iff_symmGen (r : C → C → Prop) (x y : C) :
    SE.Persistence.SymmStep r x y ↔ SymmGen r x y :=
  Iff.rfl

#print axioms reach_iff_reflTransGen
#print axioms generated_iff_eqvGen
#print axioms symmStep_iff_symmGen
