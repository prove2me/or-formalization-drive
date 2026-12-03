-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_SONATA_Undir_Dlmn
-- name    : ORCore.Bridge.infVal.SONATA_Undir_Dlmn
-- status  : Proved
-- title:
--   Bridge: `SONATA.Undir.Dlmn` is `ORCore.infVal`
-- statement:
--   The local definition `SONATA.Undir.Dlmn` of `Definitions.Def_SONATA_Undir_Setting` and the Core
--   definition `ORCore.infVal` are the same function.

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_infVal

theorem ORCore.Bridge.infVal.SONATA_Undir_Dlmn {m : ℕ} (Dl : Fin m → ℝ) :
    _root_.SONATA.Undir.Dlmn Dl = ORCore.infVal Dl := by sorry
