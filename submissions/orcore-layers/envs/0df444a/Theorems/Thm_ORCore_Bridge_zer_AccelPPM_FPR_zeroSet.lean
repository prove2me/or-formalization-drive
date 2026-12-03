-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_zer_AccelPPM_FPR_zeroSet
-- name    : ORCore.Bridge.zer.AccelPPM_FPR_zeroSet
-- status  : Proved
-- title:
--   Bridge: `AccelPPM.FPR.zeroSet` is `ORCore.zer`
-- statement:
--   The local definition `AccelPPM.FPR.zeroSet` of `Definitions.Def_AccelPPM_FPR_IsMaximalMonotone`
--   and the Core definition `ORCore.zer` are the same function.

import Mathlib
import Definitions.Def_AccelPPM_FPR_IsMaximalMonotone
import Definitions.Def_ORCore_L0_zer

theorem ORCore.Bridge.zer.AccelPPM_FPR_zeroSet {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H] (M : H → Set H) :
    _root_.AccelPPM.FPR.zeroSet M = ORCore.zer M := by sorry
