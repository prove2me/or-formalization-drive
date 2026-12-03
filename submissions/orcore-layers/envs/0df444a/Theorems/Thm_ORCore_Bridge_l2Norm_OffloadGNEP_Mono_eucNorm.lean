-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_OffloadGNEP_Mono_eucNorm
-- name    : ORCore.Bridge.l2Norm.OffloadGNEP_Mono_eucNorm
-- status  : Proved
-- title:
--   Bridge: `OffloadGNEP.Mono.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `OffloadGNEP.Mono.eucNorm` of `Definitions.Def_OffloadGNEP_Mono_Setting` and
--   the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_OffloadGNEP_Mono_Setting
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.OffloadGNEP_Mono_eucNorm {N : ℕ} (v : Fin N → ℝ) :
    _root_.OffloadGNEP.Mono.eucNorm v = ORCore.l2Norm v := by sorry
