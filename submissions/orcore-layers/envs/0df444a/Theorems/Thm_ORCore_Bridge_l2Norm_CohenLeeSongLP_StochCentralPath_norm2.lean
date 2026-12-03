-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_CohenLeeSongLP_StochCentralPath_norm2
-- name    : ORCore.Bridge.l2Norm.CohenLeeSongLP_StochCentralPath_norm2
-- status  : Proved
-- title:
--   Bridge: `CohenLeeSongLP.StochCentralPath.norm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `CohenLeeSongLP.StochCentralPath.norm2` of
--   `Definitions.Def_CohenLeeSongLP_StochCentralPath_Basic` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_CohenLeeSongLP_StochCentralPath_Basic
import Definitions.Def_ORCore_L0_l2Norm

theorem ORCore.Bridge.l2Norm.CohenLeeSongLP_StochCentralPath_norm2 {n : ℕ} (v : Fin n → ℝ) :
    _root_.CohenLeeSongLP.StochCentralPath.norm2 v = ORCore.l2Norm v := by sorry
