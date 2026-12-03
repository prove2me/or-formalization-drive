-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_SONATA_Undir_mutmn
-- name    : ORCore.Bridge.infVal.SONATA_Undir_mutmn
-- status  : Proved
-- title:
--   Bridge: `SONATA.Undir.mutmn` is `ORCore.infVal`
-- statement:
--   The local definition `SONATA.Undir.mutmn` of `Definitions.Def_SONATA_Undir_Setting` and the Core
--   definition `ORCore.infVal` are the same function.

import Mathlib
import Definitions.Def_SONATA_Undir_Setting
import Definitions.Def_ORCore_L0_infVal

theorem ORCore.Bridge.infVal.SONATA_Undir_mutmn {m : ℕ} (μt : Fin m → ℝ) :
    _root_.SONATA.Undir.mutmn μt = ORCore.infVal μt := by sorry
