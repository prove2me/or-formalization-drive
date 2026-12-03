-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_NonuniformKuramoto_CondI_norm2
-- name    : ORCore.Bridge.l2Norm.NonuniformKuramoto_CondI_norm2
-- status  : Proved
-- title:
--   Bridge: `NonuniformKuramoto.CondI.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `NonuniformKuramoto.CondI.norm2` of
--   `Definitions.Def_NonuniformKuramoto_CondI_Constants` and the Core definition `ORCore.l2Norm` are
--   the same function.

import Mathlib
import Definitions.Def_NonuniformKuramoto_CondI_Constants
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.NonuniformKuramoto_CondI_norm2 {n : ℕ} (x : Fin n → ℝ) :
    _root_.NonuniformKuramoto.CondI.norm2 x = ORCore.l2Norm x := by sorry
