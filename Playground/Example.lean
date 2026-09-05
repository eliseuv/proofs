/- Scratch space: built only by `lake build Playground`, so it never affects a plain `lake build`. -/

namespace Example

/-! ## Evaluating and inspecting -/

#eval 2 + 3 * 4
#eval [1, 2, 3].map (· * 2)
#eval (3 - 5 : Nat)   -- compare with the next line
#eval (3 - 5 : Int)

#check Nat.add_comm
#check [1, 2, 3]
#print Nat

/-! ## Definitions -/

def double (n : Nat) : Nat := n + n

def length {α : Type} : List α → Nat
  | [] => 0
  | _ :: rest => 1 + length rest

#eval double 21
#eval length ["a", "b", "c"]

/-! ## Proofs

Put the cursor after `by` and read the goal, then replace each `sorry`.
-/

example : double 2 = 4 := by
  sorry

example (n : Nat) : n + 0 = n := by
  sorry

example (n : Nat) : 0 + n = n := by   -- why might this differ from the one above?
  sorry

example (p q : Prop) (hp : p) (hq : q) : p ∧ q := by
  sorry

end Example
