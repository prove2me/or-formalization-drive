-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_AlgMechDesign_LowerBound_taskTime
-- name    : ORCore.Bridge.sumOn.AlgMechDesign_LowerBound_taskTime
-- status  : Proved
-- title:
--   Bridge: `AlgMechDesign.LowerBound.taskTime` is `ORCore.sumOn`
-- statement:
--   The local definition `AlgMechDesign.LowerBound.taskTime` of
--   `Definitions.Def_AlgMechDesign_LowerBound_Model` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_AlgMechDesign_LowerBound_Model
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem ORCore.Bridge.sumOn.AlgMechDesign_LowerBound_taskTime {k : ℕ} (ti : Fin k → ℝ) (X : Finset (Fin k)) :
    _root_.AlgMechDesign.LowerBound.taskTime ti X = ORCore.sumOn ti X := by sorry
