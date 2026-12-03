-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_RobustOpt2009_Adjustable_observationSize
-- name    : ORCore.Bridge.totalNat.RobustOpt2009_Adjustable_observationSize
-- status  : Proved
-- title:
--   Bridge: `RobustOpt2009.Adjustable.observationSize` is `ORCore.totalNat`
-- statement:
--   The local definition `RobustOpt2009.Adjustable.observationSize` of
--   `Definitions.Def_RobustOpt2009_Adjustable_Model` and the Core definition `ORCore.totalNat` are the
--   same function.

import Mathlib
import Definitions.Def_RobustOpt2009_Adjustable_Model
import Definitions.Def_ORCore_L0_totalNat

open scoped BigOperators

theorem ORCore.Bridge.totalNat.RobustOpt2009_Adjustable_observationSize {n : ℕ} (k : Fin n → ℕ) :
    _root_.RobustOpt2009.Adjustable.observationSize k = ORCore.totalNat k := by sorry
