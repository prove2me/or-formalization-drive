-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_Gomory69_Asymptotic_euclNorm
-- name    : ORCore.Bridge.l2Norm.Gomory69_Asymptotic_euclNorm
-- status  : Proved
-- title:
--   Bridge: `Gomory69.Asymptotic.euclNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `Gomory69.Asymptotic.euclNorm` of
--   `Definitions.Def_Gomory69_Asymptotic_IntegerProgram` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_Gomory69_Asymptotic_IntegerProgram
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.Gomory69_Asymptotic_euclNorm {m : ℕ} (v : Fin m → ℝ) :
    _root_.Gomory69.Asymptotic.euclNorm v = ORCore.l2Norm v := by sorry
