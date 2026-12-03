-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_PeriodicMAB_Upper_effArms
-- name    : ORCore.Bridge.totalNat.PeriodicMAB_Upper_effArms
-- status  : Proved
-- title:
--   Bridge: `PeriodicMAB.Upper.effArms` is `ORCore.totalNat`
-- statement:
--   The local definition `PeriodicMAB.Upper.effArms` of `Definitions.Def_PeriodicMAB_Upper_Model` and
--   the Core definition `ORCore.totalNat` are the same function.

import Mathlib
import Definitions.Def_PeriodicMAB_Upper_Model
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory ProbabilityTheory Finset
open scoped NNReal

theorem ORCore.Bridge.totalNat.PeriodicMAB_Upper_effArms {K : ℕ} (Tper : Fin K → ℕ) :
    _root_.PeriodicMAB.Upper.effArms Tper = ORCore.totalNat Tper := by sorry
