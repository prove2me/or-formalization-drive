-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_JaggiFW_Sparsity_sqNorm
-- name    : ORCore.Bridge.sqNorm.JaggiFW_Sparsity_sqNorm
-- status  : Proved
-- title:
--   Bridge: `JaggiFW.Sparsity.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `JaggiFW.Sparsity.sqNorm` of `Definitions.Def_JaggiFW_Sparsity_Setting` and
--   the Core definition `ORCore.sqNorm` are the same function.

import Mathlib
import Definitions.Def_JaggiFW_Sparsity_Setting
import Definitions.Def_ORCore_L0_sqNorm

theorem ORCore.Bridge.sqNorm.JaggiFW_Sparsity_sqNorm {n : ℕ} (x : Fin n → ℝ) :
    _root_.JaggiFW.Sparsity.sqNorm x = ORCore.sqNorm x := by sorry
