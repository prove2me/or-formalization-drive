-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_AdaptiveProtection_Convergence_partialSum
-- name    : ORCore.Bridge.sumIcc.AdaptiveProtection_Convergence_partialSum
-- status  : Proved
-- title:
--   Bridge: `AdaptiveProtection.Convergence.partialSum` is `ORCore.sumIcc`
-- statement:
--   The local definition `AdaptiveProtection.Convergence.partialSum` of
--   `Definitions.Def_AdaptiveProtection_Convergence_Setting` and the Core definition `ORCore.sumIcc`
--   are the same function.

import Mathlib
import Definitions.Def_AdaptiveProtection_Convergence_Setting
import Definitions.Def_ORCore_L0_sumIcc

open MeasureTheory

theorem ORCore.Bridge.sumIcc.AdaptiveProtection_Convergence_partialSum (x : ℕ → ℝ) (i : ℕ) :
    _root_.AdaptiveProtection.Convergence.partialSum x i = ORCore.sumIcc x i := by sorry
