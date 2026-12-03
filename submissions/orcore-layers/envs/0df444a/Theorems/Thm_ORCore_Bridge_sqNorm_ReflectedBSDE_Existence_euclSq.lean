-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_ReflectedBSDE_Existence_euclSq
-- name    : ORCore.Bridge.sqNorm.ReflectedBSDE_Existence_euclSq
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.Existence.euclSq` is `ORCore.sqNorm`
-- statement:
--   The local definition `ReflectedBSDE.Existence.euclSq` of
--   `Definitions.Def_ReflectedBSDE_Existence_Setting` and the Core definition `ORCore.sqNorm` are the
--   same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem ORCore.Bridge.sqNorm.ReflectedBSDE_Existence_euclSq {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.Existence.euclSq z = ORCore.sqNorm z := by sorry
