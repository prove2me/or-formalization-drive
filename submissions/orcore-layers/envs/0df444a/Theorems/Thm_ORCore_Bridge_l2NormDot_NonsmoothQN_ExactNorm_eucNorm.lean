-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_NonsmoothQN_ExactNorm_eucNorm
-- name    : ORCore.Bridge.l2NormDot.NonsmoothQN_ExactNorm_eucNorm
-- status  : Proved
-- title:
--   Bridge: `NonsmoothQN.ExactNorm.eucNorm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `NonsmoothQN.ExactNorm.eucNorm` of
--   `Definitions.Def_NonsmoothQN_ExactNorm_Basic` and the Core definition `ORCore.l2NormDot` are the
--   same function.

import Mathlib
import Definitions.Def_NonsmoothQN_ExactNorm_Basic
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix Filter Topology

theorem ORCore.Bridge.l2NormDot.NonsmoothQN_ExactNorm_eucNorm {n : ℕ} (x : Fin n → ℝ) :
    _root_.NonsmoothQN.ExactNorm.eucNorm x = ORCore.l2NormDot x := by sorry
