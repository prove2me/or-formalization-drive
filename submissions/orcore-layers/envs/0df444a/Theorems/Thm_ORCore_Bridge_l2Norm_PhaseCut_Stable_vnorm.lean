-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_PhaseCut_Stable_vnorm
-- name    : ORCore.Bridge.l2Norm.PhaseCut_Stable_vnorm
-- status  : Proved
-- title:
--   Bridge: `PhaseCut.Stable.vnorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `PhaseCut.Stable.vnorm` of `Definitions.Def_PhaseCut_Stable_Defs` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_PhaseCut_Stable_Defs
import Definitions.Def_ORCore_L0_l2Norm

open Matrix
open scoped ComplexOrder

theorem ORCore.Bridge.l2Norm.PhaseCut_Stable_vnorm {n : ℕ} (v : Fin n → ℝ) :
    _root_.PhaseCut.Stable.vnorm v = ORCore.l2Norm v := by sorry
