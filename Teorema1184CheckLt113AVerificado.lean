import Teorema1184CheckLt113A

namespace Teorema1184CheckLt113AVerificado

open CuadradosMagicos3x3.Nivel3.Seccion8_83

theorem teorema_1184_check_lt113_a : ∀ r : Fin 57, checkLt113Prop r.val :=
  check_lt113_a

theorem motor1_universal_lt57 (d : ℕ) (hd : d < 57) : checkLt113Prop d :=
  check_lt113_a ⟨d, hd⟩

theorem motor2_sobrevivientes_exactos_lt57 :
    ∀ r : Fin 57,
      let d := r.val
      (d % 2 = 1 ∧ ¬ 17 ∣ d ∧ sinPrimos3Mod4 d ∧ ¬ IsSquare (d : ZMod 17)) →
      (d = 5 ∨ d = 29 ∨ d = 37 ∨ d = 41) := by
  decide

private lemma not_sq_mod17 (c : ZMod 17) (h : ∀ x : ZMod 17, x * x ≠ c) : ¬ IsSquare c := by
  rintro ⟨x, hx⟩
  exact h x hx.symm

theorem motor3_testigos_cuatro_sobrevivientes :
    (5 % 2 = 1 ∧ ¬ 17 ∣ 5 ∧ sinPrimos3Mod4 5 ∧ ¬ IsSquare ((5 : ℕ) : ZMod 17)) ∧
    (29 % 2 = 1 ∧ ¬ 17 ∣ 29 ∧ sinPrimos3Mod4 29 ∧ ¬ IsSquare ((29 : ℕ) : ZMod 17)) ∧
    (37 % 2 = 1 ∧ ¬ 17 ∣ 37 ∧ sinPrimos3Mod4 37 ∧ ¬ IsSquare ((37 : ℕ) : ZMod 17)) ∧
    (41 % 2 = 1 ∧ ¬ 17 ∣ 41 ∧ sinPrimos3Mod4 41 ∧ ¬ IsSquare ((41 : ℕ) : ZMod 17)) := by
  refine ⟨⟨by decide, by decide, by decide, not_sq_mod17 _ (by decide)⟩,
          ⟨by decide, by decide, by decide, not_sq_mod17 _ (by decide)⟩,
          ⟨by decide, by decide, by decide, not_sq_mod17 _ (by decide)⟩,
          ⟨by decide, by decide, by decide, not_sq_mod17 _ (by decide)⟩⟩

theorem teorema_maestro_1184 :
    (∀ r : Fin 57, checkLt113Prop r.val) ∧
    (∀ r : Fin 57, let d := r.val;
      (d % 2 = 1 ∧ ¬ 17 ∣ d ∧ sinPrimos3Mod4 d ∧ ¬ IsSquare (d : ZMod 17)) →
      (d = 5 ∨ d = 29 ∨ d = 37 ∨ d = 41)) :=
  ⟨teorema_1184_check_lt113_a, motor2_sobrevivientes_exactos_lt57⟩

#print axioms teorema_1184_check_lt113_a
#print axioms motor1_universal_lt57
#print axioms motor2_sobrevivientes_exactos_lt57
#print axioms motor3_testigos_cuatro_sobrevivientes
#print axioms teorema_maestro_1184

end Teorema1184CheckLt113AVerificado
