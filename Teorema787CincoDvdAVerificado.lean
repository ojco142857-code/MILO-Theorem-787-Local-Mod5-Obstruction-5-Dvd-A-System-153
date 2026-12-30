import Teorema787CincoDvdA
import Mathlib.Tactic.Ring

/-!
# Verificación estructural del Teorema #787 de MILO (`cinco_dvd_a_en_153`)
Lean 4.36.0 + Mathlib (imports focalizados), 0 `sorry`, 0 `sorryAx`, sin `native_decide`.
-/

namespace MILO.Teorema787

open CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153

/-- Teorema #787 del Índice Maestro de MILO (`cinco_dvd_a_en_153`). -/
theorem teorema_787_cinco_dvd_a_en_153 (g F a : ℤ)
    (hF : ¬ (5 : ℤ) ∣ F)
    (hg5 : ¬ (5 : ℤ) ∣ g)
    (hg : g ^ 2 = F ^ 2 + 16 * a ^ 2) :
    (5 : ℤ) ∣ a :=
  cinco_dvd_a_en_153 g F a hF hg5 hg

/-- Motor 1: puente algebraico de residuos cuadráticos mod 5 (`x^2 = 1 ∨ x^2 = 4` para `x ≠ 0`) y reducción `16 ≡ 1 (mod 5)`. -/
theorem motor1_cuadrados_no_nulos_mod5 :
    (∀ x : ZMod 5, x ≠ 0 → x ^ 2 = 1 ∨ x ^ 2 = 4) ∧
    (∀ x y z : ZMod 5, x ≠ 0 → y ≠ 0 → x ^ 2 = y ^ 2 + z ^ 2 → z = 0) := by
  decide

/-- Motor 2: corolario de congruencia `g^2 ≡ F^2 (mod 25)` y factorización `25 ∣ (g - F) * (g + F)` bajo las hipótesis de `#787`. -/
theorem motor2_congruencia_mod25 (g F a : ℤ)
    (hF : ¬ (5 : ℤ) ∣ F)
    (hg5 : ¬ (5 : ℤ) ∣ g)
    (hg : g ^ 2 = F ^ 2 + 16 * a ^ 2) :
    (25 : ℤ) ∣ (g - F) * (g + F) := by
  obtain ⟨k, rfl⟩ := cinco_dvd_a_en_153 g F a hF hg5 hg
  refine ⟨16 * k ^ 2, ?_⟩
  have hdiff : (g - F) * (g + F) = g ^ 2 - F ^ 2 := by ring
  rw [hdiff, hg]
  ring

/-- Motor 3: necesidad estricta de ambas hipótesis (`5 ∤ g` y `5 ∤ F`) mediante contraejemplos enteros exactos. -/
theorem motor3_necesidad_hipotesis :
    ((5 : ℤ) ^ 2 = 3 ^ 2 + 16 * 1 ^ 2 ∧ ¬ (5 : ℤ) ∣ 3 ∧ ¬ (5 : ℤ) ∣ 1) ∧
    ((13 : ℤ) ^ 2 = 5 ^ 2 + 16 * 3 ^ 2 ∧ ¬ (5 : ℤ) ∣ 13 ∧ ¬ (5 : ℤ) ∣ 3) := by
  refine ⟨⟨by norm_num, by omega, by omega⟩, ⟨by norm_num, by omega, by omega⟩⟩

/-- Motor 4: testigo positivo no trivial que satisface todas las hipótesis del Teorema #787 (`(g, F, a) = (29, 21, 5)`). -/
theorem motor4_testigo_positivo_no_trivial :
    (29 : ℤ) ^ 2 = 21 ^ 2 + 16 * 5 ^ 2 ∧
    ¬ (5 : ℤ) ∣ 21 ∧
    ¬ (5 : ℤ) ∣ 29 ∧
    (5 : ℤ) ∣ 5 ∧
    (25 : ℤ) ∣ ((29 : ℤ) - 21) * (29 + 21) := by
  refine ⟨by norm_num, by omega, by omega, ⟨1, by norm_num⟩, ⟨16, by norm_num⟩⟩

/-- Teorema Maestro del Teorema #787 de MILO. -/
theorem teorema_maestro_787 :
    (∀ g F a : ℤ, ¬ (5 : ℤ) ∣ F → ¬ (5 : ℤ) ∣ g → g ^ 2 = F ^ 2 + 16 * a ^ 2 →
      (5 : ℤ) ∣ a ∧ (25 : ℤ) ∣ (g - F) * (g + F)) ∧
    (∀ x : ZMod 5, x ≠ 0 → x ^ 2 = 1 ∨ x ^ 2 = 4) ∧
    ((5 : ℤ) ^ 2 = 3 ^ 2 + 16 * 1 ^ 2 ∧ (13 : ℤ) ^ 2 = 5 ^ 2 + 16 * 3 ^ 2) ∧
    ((29 : ℤ) ^ 2 = 21 ^ 2 + 16 * 5 ^ 2) := by
  refine ⟨fun g F a hF hg5 hg => ⟨cinco_dvd_a_en_153 g F a hF hg5 hg,
                                   motor2_congruencia_mod25 g F a hF hg5 hg⟩,
          motor1_cuadrados_no_nulos_mod5.1,
          ⟨motor3_necesidad_hipotesis.1.1, motor3_necesidad_hipotesis.2.1⟩,
          motor4_testigo_positivo_no_trivial.1⟩

#print axioms teorema_787_cinco_dvd_a_en_153
#print axioms motor1_cuadrados_no_nulos_mod5
#print axioms motor2_congruencia_mod25
#print axioms motor3_necesidad_hipotesis
#print axioms motor4_testigo_positivo_no_trivial
#print axioms teorema_maestro_787

end MILO.Teorema787
