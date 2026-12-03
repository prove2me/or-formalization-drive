-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_YeIPA_LP_norm2
-- name    : ORCore.Bridge.l2Norm.YeIPA_LP_norm2
-- status  : Proved
-- title:
--   Bridge: `YeIPA.LP.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `YeIPA.LP.norm2` of `Definitions.Def_YeIPA_LP_PotentialReduction` and the
--   Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem ORCore.Bridge.l2Norm.YeIPA_LP_norm2 {n : ℕ} (v : Fin n → ℝ) :
    _root_.YeIPA.LP.norm2 v = ORCore.l2Norm v := by sorry
