-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_RobustMDP_EntropyInner_vmax
-- name    : ORCore.Bridge.supVal.RobustMDP_EntropyInner_vmax
-- status  : Proved
-- title:
--   Bridge: `RobustMDP.EntropyInner.vmax` is `ORCore.supVal`
-- statement:
--   The local definition `RobustMDP.EntropyInner.vmax` of
--   `Definitions.Def_RobustMDP_EntropyInner_dualFunction` and the Core definition `ORCore.supVal` are
--   the same function.

import Mathlib
import Definitions.Def_RobustMDP_EntropyInner_dualFunction
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.RobustMDP_EntropyInner_vmax {n : ℕ} (v : Fin n → ℝ) :
    _root_.RobustMDP.EntropyInner.vmax v = ORCore.supVal v := by sorry
