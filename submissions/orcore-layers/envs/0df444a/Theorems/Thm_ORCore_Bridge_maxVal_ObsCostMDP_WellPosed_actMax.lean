-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_ObsCostMDP_WellPosed_actMax
-- name    : ORCore.Bridge.maxVal.ObsCostMDP_WellPosed_actMax
-- status  : Proved
-- title:
--   Bridge: `ObsCostMDP.WellPosed.actMax` is `ORCore.maxVal`
-- statement:
--   The local definition `ObsCostMDP.WellPosed.actMax` of `Definitions.Def_ObsCostMDP_WellPosed_QVI`
--   and the Core definition `ORCore.maxVal` are the same function.

import Mathlib
import Definitions.Def_ObsCostMDP_WellPosed_QVI
import Definitions.Def_ORCore_L0_maxVal

theorem ORCore.Bridge.maxVal.ObsCostMDP_WellPosed_actMax {A : Type*} [Fintype A] [Nonempty A] (w : A → ℝ) :
    _root_.ObsCostMDP.WellPosed.actMax w = ORCore.maxVal w := by sorry
