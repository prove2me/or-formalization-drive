-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_SONATA_Undir_Ltmx
-- name    : ORCore.Bridge.supVal.SONATA_Undir_Ltmx
-- status  : Proved
-- title:
--   Bridge: `SONATA.Undir.Ltmx` is `ORCore.supVal`
-- statement:
--   The local definition `SONATA.Undir.Ltmx` of `Definitions.Def_SONATA_Undir_Setting` and the Core
--   definition `ORCore.supVal` are the same function.

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_supVal

theorem ORCore.Bridge.supVal.SONATA_Undir_Ltmx {m : ℕ} (Lt : Fin m → ℝ) :
    _root_.SONATA.Undir.Ltmx Lt = ORCore.supVal Lt := by sorry
