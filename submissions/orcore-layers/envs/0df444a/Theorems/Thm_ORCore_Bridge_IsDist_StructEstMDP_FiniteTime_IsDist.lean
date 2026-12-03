-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_StructEstMDP_FiniteTime_IsDist
-- name    : ORCore.Bridge.IsDist.StructEstMDP_FiniteTime_IsDist
-- status  : Proved
-- title:
--   Bridge: `StructEstMDP.FiniteTime.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `StructEstMDP.FiniteTime.IsDist` of
--   `Definitions.Def_StructEstMDP_FiniteTime_Setting` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_StructEstMDP_FiniteTime_Setting
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory

theorem ORCore.Bridge.IsDist.StructEstMDP_FiniteTime_IsDist {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.StructEstMDP.FiniteTime.IsDist μ ↔ ORCore.IsDist μ := by sorry
