import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.NormNum

/-!
# Teorema #787 de MILO (`cinco_dvd_a_en_153`)
Extracto puro en Lean 4.36.0 + Mathlib de `FORMAL_N3/Sistema153_8_43.lean` (líneas 148–159).
Obstrucción local módulo 5 en el sistema acoplado de `N_* = 25, m_G = 153`:
si `5 ∤ F`, `5 ∤ g` y `g^2 = F^2 + 16 * a^2`, entonces necesariamente `5 ∣ a`.
-/

namespace CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153

/-- Teorema #787 de MILO: divisibilidad forzosa `5 ∣ a` en `g^2 = F^2 + 16 * a^2` cuando `5 ∤ F` y `5 ∤ g`. -/
theorem cinco_dvd_a_en_153 (g F a : ℤ)
    (hF : ¬ (5 : ℤ) ∣ F)
    (hg5 : ¬ (5 : ℤ) ∣ g)
    (hg : g ^ 2 = F ^ 2 + 16 * a ^ 2) :
    (5 : ℤ) ∣ a := by
  have hm := congrArg (fun z : ℤ => (z : ZMod 5)) hg
  push_cast at hm
  have hF0 : (F : ZMod 5) ≠ 0 := fun h => hF ((ZMod.intCast_zmod_eq_zero_iff_dvd F 5).mp h)
  have hg0 : (g : ZMod 5) ≠ 0 := fun h => hg5 ((ZMod.intCast_zmod_eq_zero_iff_dvd g 5).mp h)
  have aux : ∀ x y z : ZMod 5, y ≠ 0 → x ≠ 0 → x ^ 2 = y ^ 2 + 16 * z ^ 2 → z = 0 := by decide
  have ha0 : (a : ZMod 5) = 0 := aux (g : ZMod 5) (F : ZMod 5) (a : ZMod 5) hF0 hg0 hm
  exact (ZMod.intCast_zmod_eq_zero_iff_dvd a 5).mp ha0

end CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153
