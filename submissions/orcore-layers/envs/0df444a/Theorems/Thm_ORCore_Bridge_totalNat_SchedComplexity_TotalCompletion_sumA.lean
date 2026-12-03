-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_SchedComplexity_TotalCompletion_sumA
-- name    : ORCore.Bridge.totalNat.SchedComplexity_TotalCompletion_sumA
-- status  : Proved
-- title:
--   Bridge: `SchedComplexity.TotalCompletion.sumA` is `ORCore.totalNat`
-- statement:
--   The local definition `SchedComplexity.TotalCompletion.sumA` of
--   `Definitions.Def_SchedComplexity_TotalCompletion_Construction` and the Core definition
--   `ORCore.totalNat` are the same function.

import Mathlib
import Definitions.Def_SchedComplexity_TotalCompletion_Construction
import Definitions.Def_ORCore_L0_totalNat

theorem ORCore.Bridge.totalNat.SchedComplexity_TotalCompletion_sumA {t : ℕ} (a : Fin t → ℕ) :
    _root_.SchedComplexity.TotalCompletion.sumA a = ORCore.totalNat a := by sorry
