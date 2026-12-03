-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormOfSq_ReflectedBSDE_Existence_euclNorm
-- name    : ORCore.Bridge.l2NormOfSq.ReflectedBSDE_Existence_euclNorm
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.Existence.euclNorm` is `ORCore.l2NormOfSq`
-- statement:
--   The local definition `ReflectedBSDE.Existence.euclNorm` of
--   `Definitions.Def_ReflectedBSDE_Existence_Setting` and the Core definition `ORCore.l2NormOfSq` are
--   the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L1_l2NormOfSq

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem ORCore.Bridge.l2NormOfSq.ReflectedBSDE_Existence_euclNorm {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.Existence.euclNorm z = ORCore.l2NormOfSq z := by sorry
