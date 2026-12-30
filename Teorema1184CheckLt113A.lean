import Mathlib.Data.ZMod.Basic
import Mathlib.FieldTheory.Finite.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.NormNum.Prime
import Lean.Elab.Tactic.Omega

namespace CuadradosMagicos3x3.Nivel3.Seccion8_83

instance : Fact (Nat.Prime 17) := ⟨by norm_num⟩

abbrev sinPrimos3Mod4 (d : ℕ) : Prop :=
  ¬ 3 ∣ d ∧ ¬ 7 ∣ d ∧ ¬ 11 ∣ d ∧ ¬ 19 ∣ d ∧ ¬ 23 ∣ d ∧ ¬ 31 ∣ d ∧
  ¬ 43 ∣ d ∧ ¬ 47 ∣ d ∧ ¬ 59 ∣ d ∧ ¬ 67 ∣ d ∧ ¬ 71 ∣ d ∧ ¬ 79 ∣ d ∧
  ¬ 83 ∣ d ∧ ¬ 103 ∣ d ∧ ¬ 107 ∣ d

abbrev checkLt113Prop (d : ℕ) : Prop :=
  (d % 2 = 1 ∧ ¬ 17 ∣ d ∧ sinPrimos3Mod4 d ∧ ¬ IsSquare (d : ZMod 17)) →
  (5 ∣ d ∨ d = 29 ∨ d = 37 ∨ d = 41 ∨ d = 61 ∨ d = 73 ∨ d = 97 ∨ d = 109)

theorem check_lt113_a : ∀ r : Fin 57, checkLt113Prop r.val := by decide

end CuadradosMagicos3x3.Nivel3.Seccion8_83
