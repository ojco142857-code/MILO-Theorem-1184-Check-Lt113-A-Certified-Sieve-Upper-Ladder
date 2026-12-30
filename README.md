# Teorema #1184 de MILO — Criba certificada de la primera mitad $d < 57$ en la escalera superior ($d < 113$)

**Identificador Lean 4:** `CuadradosMagicos3x3.Nivel3.Seccion8_83.check_lt113_a`  
**Archivo fuente en MILO:** `FORMAL_N3/EscaleraSuperiorYMod289_61_8_83.lean` (L108--L117)  
**Autor:** Guillermo Antonio Rojas Avilés — MILO (Honda, Tolima, Colombia) — https://cuadradosmagicos3x3.com/  
**Fecha de certificación del paquete:** 30 de diciembre de 2026  

---

## Español

El **Teorema #1184** (`check_lt113_a`) certifica en Lean 4.36.0 + Mathlib la primera mitad ($0 \le d < 57$) de la criba de la escalera superior ($d < 113$), demostrando que los únicos cuatro sobrevivientes exactos en $[0, 56]$ son $d \in \{5, 29, 37, 41\}$.

### Contenido del paquete (12 archivos canónicos)
1. `Articulo_Cientifico_Teorema_1184.pdf` y `Articulo_Cientifico_Teorema_1184.tex`
2. `Demostracion_Completa_Teorema_1184.pdf` y `Demostracion_Completa_Teorema_1184.tex`
3. `Teorema1184CheckLt113A.lean` (extracto autocontenido del Teorema #1184)
4. `Teorema1184CheckLt113AVerificado.lean` (puente algebraico, motores estructurales y Teorema Maestro)
5. `README.md`
6. `VERIFICACION_FINAL_LEAN.txt` y `verificacion_lean_registro.txt`
7. `lakefile.lean`, `lake-manifest.json` y `lean-toolchain`

### Verificación formal
- **Lean 4.36.0 + Mathlib:** `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, sin `native_decide`, únicamente axiomas estándar (`#print axioms`).
- **SymPy:** verificación independiente en aritmética entera/modular exacta.

---

## English

# MILO Theorem #1184 — Certified Sieve for the First Half d < 57 of the Upper Ladder (d < 113)

**Theorem #1184** (`check_lt113_a`) certifies in Lean 4.36.0 + Mathlib the first half ($0 \le d < 57$) of the upper-ladder sieve ($d < 113$), proving that the exact four survivors in $[0, 56]$ are $d \in \{5, 29, 37, 41\}$.

### Formal Verification
- **Lean 4.36.0 + Mathlib:** `EXIT_CODE = 0`, `0 sorry`, `0 sorryAx`, no `native_decide`, standard axioms only (`#print axioms`).
- **SymPy:** independent exact arithmetic verification.
