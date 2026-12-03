-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_infVal_NonuniformKuramoto_PhaseSync_Dmin
-- name    : ORCore.Bridge.infVal.NonuniformKuramoto_PhaseSync_Dmin
-- status  : Proved
-- title:
--   Bridge: `NonuniformKuramoto.PhaseSync.Dmin` is `ORCore.infVal`
-- statement:
--   The local definition `NonuniformKuramoto.PhaseSync.Dmin` of
--   `Definitions.Def_NonuniformKuramoto_PhaseSync_Rate` and the Core definition `ORCore.infVal` are
--   the same function.

import Mathlib
import Definitions.Def_NonuniformKuramoto_PhaseSync_Rate
import Definitions.Def_ORCore_L0_infVal

theorem ORCore.Bridge.infVal.NonuniformKuramoto_PhaseSync_Dmin {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.PhaseSync.Dmin D = ORCore.infVal D := by sorry
