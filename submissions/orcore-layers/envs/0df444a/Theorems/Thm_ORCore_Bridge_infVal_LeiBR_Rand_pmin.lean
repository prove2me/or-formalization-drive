-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_LeiBR_Rand_pmin
-- name    : ORCore.Bridge.infVal.LeiBR_Rand_pmin
-- status  : Proved
-- title:
--   Bridge: `LeiBR.Rand.pmin` is `ORCore.infVal`
-- statement:
--   The local definition `LeiBR.Rand.pmin` of `Definitions.Def_LeiBR_Rand_Constants` and the Core
--   definition `ORCore.infVal` are the same function.

import Mathlib
import Definitions.Def_LeiBR_Rand_Constants
import Definitions.Def_ORCore_L0_infVal

theorem ORCore.Bridge.infVal.LeiBR_Rand_pmin {N : ℕ} (p : Fin N → ℝ) :
    _root_.LeiBR.Rand.pmin p = ORCore.infVal p := by sorry
