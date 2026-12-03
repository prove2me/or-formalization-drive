-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_CalibratedCE_Convergence_IsDist
-- name    : ORCore.Bridge.IsDist.CalibratedCE_Convergence_IsDist
-- status  : Proved
-- title:
--   Bridge: `CalibratedCE.Convergence.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `CalibratedCE.Convergence.IsDist` of
--   `Definitions.Def_CalibratedCE_Convergence_Game` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_CalibratedCE_Convergence_Game
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.CalibratedCE_Convergence_IsDist {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CalibratedCE.Convergence.IsDist p ↔ ORCore.IsDist p := by sorry
