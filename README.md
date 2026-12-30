# Teorema #787 de MILO (`cinco_dvd_a_en_153`)

## Español

**Obstrucción local módulo $5$ en el sistema acoplado $m_G = 153$: $5 \nmid F \land 5 \nmid g \land g^2 = F^2 + 16a^2 \implies 5 \mid a$**

- **Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Identificador Lean 4:** `CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153.cinco_dvd_a_en_153`
- **Fuente en MILO:** `FORMAL_N3/Sistema153_8_43.lean` (líneas 148–159)
- **Verificación formal:** Lean 4.36.0 + Mathlib, `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, solo axiomas estándar, auditado independientemente con SymPy.

### Enunciado matemático

En la Sección 8.43 del Nivel 3 ($N_3$) de MILO (sistema acoplado $N_* = 25, m_G = 153$), el **Teorema #787** demuestra que para cualesquiera enteros $g, F, a \in \mathbb{Z}$ con $5 \nmid F$, $5 \nmid g$ y $g^2 = F^2 + 16a^2$, se cumple necesariamente $5 \mid a$ y, en consecuencia, $25 \mid (g - F)(g + F)$. Se certifican además la clasificación completa de cuadrados no nulos en $\mathbb{Z}/5\mathbb{Z}$, la necesidad estricta de ambas hipótesis mediante los contraejemplos $(5, 3, 1)$ y $(13, 5, 3)$, y el testigo positivo $(29, 21, 5)$.

### Delimitación honesta del alcance

Este paquete certifica incondicionalmente la obstrucción local módulo $5$ ($5 \mid a$) y su corolario módulo $25$ sobre $g^2 = F^2 + 16a^2$. No cierra por sí solo el resto de la Sección 8.43, el cierre global de $N_3$ ni el problema $9/9$ para $\omega(E) \ge 4$.

---

## English

**Local Obstruction Modulo $5$ in the Coupled System $m_G = 153$: $5 \nmid F \land 5 \nmid g \land g^2 = F^2 + 16a^2 \implies 5 \mid a$**

- **Author:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) · https://cuadradosmagicos3x3.com/
- **Lean 4 identifier:** `CuadradosMagicos3x3.Nivel3.Seccion8_43.Sistema153.cinco_dvd_a_en_153`
- **MILO source:** `FORMAL_N3/Sistema153_8_43.lean` (lines 148–159)
- **Formal verification:** Lean 4.36.0 + Mathlib, `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, standard axioms only, independently audited in SymPy.

### Mathematical Statement

In Section 8.43 of Level 3 ($N_3$) of MILO (coupled system $N_* = 25, m_G = 153$), **Theorem #787** proves that for all integers $g, F, a \in \mathbb{Z}$ with $5 \nmid F$, $5 \nmid g$, and $g^2 = F^2 + 16a^2$, one necessarily has $5 \mid a$ and consequently $25 \mid (g - F)(g + F)$. The package also certifies the full classification of nonzero squares in $\mathbb{Z}/5\mathbb{Z}$, strict necessity of both hypotheses via counterexamples $(5, 3, 1)$ and $(13, 5, 3)$, and the positive witness $(29, 21, 5)$.

### Honest Scope Delimitation

This package unconditionally certifies the local obstruction modulo $5$ ($5 \mid a$) and its modulo-$25$ corollary for $g^2 = F^2 + 16a^2$. It does not by itself close the remainder of Section 8.43, global $N_3$, or the general $9/9$ problem for $\omega(E) \ge 4$.

---

## Contenido del paquete (12 archivos canónicos)

1. `Articulo_Cientifico_Teorema_787.pdf` y `Articulo_Cientifico_Teorema_787.tex`
2. `Demostracion_Completa_Teorema_787.pdf` y `Demostracion_Completa_Teorema_787.tex`
3. `Teorema787CincoDvdA.lean` y `Teorema787CincoDvdAVerificado.lean`
4. `README.md`, `VERIFICACION_FINAL_LEAN.txt`, `verificacion_lean_registro.txt`
5. `lakefile.lean`, `lake-manifest.json`, `lean-toolchain`
