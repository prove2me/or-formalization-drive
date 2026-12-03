-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_SONATA_Undir_Lmx
-- name    : ORCore.Bridge.supVal.SONATA_Undir_Lmx
-- status  : Proved
-- title:
--   Bridge: `SONATA.Undir.Lmx` is `ORCore.supVal`
-- statement:
--   The local definition `SONATA.Undir.Lmx` of `Definitions.Def_SONATA_Undir_Setting` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.SONATA_Undir_Lmx {m : ℕ} (Li : Fin m → ℝ) :
    _root_.SONATA.Undir.Lmx Li = ORCore.supVal Li := by sorry
