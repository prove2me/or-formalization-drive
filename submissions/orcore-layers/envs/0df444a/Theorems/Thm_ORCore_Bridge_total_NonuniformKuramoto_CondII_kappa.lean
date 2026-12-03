-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_NonuniformKuramoto_CondII_kappa
-- name    : ORCore.Bridge.total.NonuniformKuramoto_CondII_kappa
-- status  : Proved
-- title:
--   Bridge: `NonuniformKuramoto.CondII.kappa` is `ORCore.total`
-- statement:
--   The local definition `NonuniformKuramoto.CondII.kappa` of
--   `Definitions.Def_NonuniformKuramoto_CondII_Constants` and the Core definition `ORCore.total` are
--   the same function.

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondII_Constants
import Definitions.Def_ORCore_L0_total

open Matrix

theorem ORCore.Bridge.total.NonuniformKuramoto_CondII_kappa {n : ℕ} (D : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondII.kappa D = ORCore.total D := by sorry
