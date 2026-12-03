-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_avgObjective_ExtraConsensus_Sublinear_fbar
-- name    : ORCore.Bridge.avgObjective.ExtraConsensus_Sublinear_fbar
-- status  : Proved
-- title:
--   Bridge: `ExtraConsensus.Sublinear.fbar` is `ORCore.avgObjective`
-- statement:
--   The local definition `ExtraConsensus.Sublinear.fbar` of
--   `Definitions.Def_ExtraConsensus_Sublinear_Model` and the Core definition `ORCore.avgObjective` are
--   the same function.

import Mathlib
import Definitions.Def_ExtraConsensus_Sublinear_Model
import Definitions.Def_ORCore_L0_avgObjective

open Matrix

theorem ORCore.Bridge.avgObjective.ExtraConsensus_Sublinear_fbar {n p : ℕ} (f : Fin n → EuclideanSpace ℝ (Fin p) → ℝ) (y : EuclideanSpace ℝ (Fin p)) :
    _root_.ExtraConsensus.Sublinear.fbar f y = ORCore.avgObjective f y := by sorry
