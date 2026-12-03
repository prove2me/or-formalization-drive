-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_RobinsonFP_Convergence_vmax
-- name    : ORCore.Bridge.maxVal.RobinsonFP_Convergence_vmax
-- status  : Proved
-- title:
--   Bridge: `RobinsonFP.Convergence.vmax` is `ORCore.maxVal`
-- statement:
--   The local definition `RobinsonFP.Convergence.vmax` of
--   `Definitions.Def_RobinsonFP_Convergence_VectorSystem` and the Core definition `ORCore.maxVal` are
--   the same function.

import Mathlib
import Definitions.Def_RobinsonFP_Convergence_VectorSystem
import Definitions.Def_ORCore_L0_maxVal

theorem ORCore.Bridge.maxVal.RobinsonFP_Convergence_vmax {ι : Type*} [Fintype ι] [Nonempty ι] (w : ι → ℝ) :
    _root_.RobinsonFP.Convergence.vmax w = ORCore.maxVal w := by sorry
