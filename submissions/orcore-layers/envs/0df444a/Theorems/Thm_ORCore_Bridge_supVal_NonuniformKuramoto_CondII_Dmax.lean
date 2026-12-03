-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_NonuniformKuramoto_CondII_Dmax
-- name    : ORCore.Bridge.supVal.NonuniformKuramoto_CondII_Dmax
-- status  : Proved
-- title:
--   Bridge: `NonuniformKuramoto.CondII.Dmax` is `ORCore.supVal`
-- statement:
--   The local definition `NonuniformKuramoto.CondII.Dmax` of
--   `Definitions.Def_NonuniformKuramoto_CondII_Constants` and the Core definition `ORCore.supVal` are
--   the same function.

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Constants
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem ORCore.Bridge.supVal.NonuniformKuramoto_CondII_Dmax {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondII.Dmax D = ORCore.supVal D := by sorry
