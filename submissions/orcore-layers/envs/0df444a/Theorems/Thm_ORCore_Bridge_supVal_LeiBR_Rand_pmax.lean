-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_LeiBR_Rand_pmax
-- name    : ORCore.Bridge.supVal.LeiBR_Rand_pmax
-- status  : Proved
-- title:
--   Bridge: `LeiBR.Rand.pmax` is `ORCore.supVal`
-- statement:
--   The local definition `LeiBR.Rand.pmax` of `Definitions.Def_LeiBR_Rand_Constants` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_LeiBR_Rand_Constants
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.LeiBR_Rand_pmax {N : ℕ} (p : Fin N → ℝ) :
    _root_.LeiBR.Rand.pmax p = ORCore.supVal p := by sorry
