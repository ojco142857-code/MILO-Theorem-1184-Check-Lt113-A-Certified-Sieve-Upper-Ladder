import Lake
open Lake DSL

package teorema_1184_check_lt113_a where
  leanOptions := #[]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.36.0"

@[default_target]
lean_lib Teorema1184CheckLt113A where
  roots := #[`Teorema1184CheckLt113A]

lean_lib Teorema1184CheckLt113AVerificado where
  roots := #[`Teorema1184CheckLt113AVerificado]
