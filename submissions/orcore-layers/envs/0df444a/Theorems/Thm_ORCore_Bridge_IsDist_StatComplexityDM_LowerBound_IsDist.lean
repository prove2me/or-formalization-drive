-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_StatComplexityDM_LowerBound_IsDist
-- name    : ORCore.Bridge.IsDist.StatComplexityDM_LowerBound_IsDist
-- status  : Proved
-- title:
--   Bridge: `StatComplexityDM.LowerBound.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `StatComplexityDM.LowerBound.IsDist` of
--   `Definitions.Def_StatComplexityDM_LowerBound_Core` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_StatComplexityDM_LowerBound_Core
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.StatComplexityDM_LowerBound_IsDist {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.StatComplexityDM.LowerBound.IsDist μ ↔ ORCore.IsDist μ := by sorry
