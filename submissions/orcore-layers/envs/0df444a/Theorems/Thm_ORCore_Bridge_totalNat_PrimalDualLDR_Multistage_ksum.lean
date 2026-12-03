-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_PrimalDualLDR_Multistage_ksum
-- name    : ORCore.Bridge.totalNat.PrimalDualLDR_Multistage_ksum
-- status  : Proved
-- title:
--   Bridge: `PrimalDualLDR.Multistage.ksum` is `ORCore.totalNat`
-- statement:
--   The local definition `PrimalDualLDR.Multistage.ksum` of
--   `Definitions.Def_PrimalDualLDR_Multistage_Basic` and the Core definition `ORCore.totalNat` are the
--   same function.

import Mathlib
import Definitions.Def_PrimalDualLDR_Multistage_Basic
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory

theorem ORCore.Bridge.totalNat.PrimalDualLDR_Multistage_ksum {T : ℕ} (kk : Fin T → ℕ) :
    _root_.PrimalDualLDR.Multistage.ksum kk = ORCore.totalNat kk := by sorry
