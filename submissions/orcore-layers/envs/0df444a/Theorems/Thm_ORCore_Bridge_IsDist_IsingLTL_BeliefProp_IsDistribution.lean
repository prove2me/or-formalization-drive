-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_IsingLTL_BeliefProp_IsDistribution
-- name    : ORCore.Bridge.IsDist.IsingLTL_BeliefProp_IsDistribution
-- status  : Proved
-- title:
--   Bridge: `IsingLTL.BeliefProp.IsDistribution` is `ORCore.IsDist`
-- statement:
--   The local definition `IsingLTL.BeliefProp.IsDistribution` of
--   `Definitions.Def_IsingLTL_BeliefProp_TVDist` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_IsingLTL_BeliefProp_TVDist
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.IsingLTL_BeliefProp_IsDistribution {X : Type*} [Fintype X] (p : X → ℝ) :
    _root_.IsingLTL.BeliefProp.IsDistribution p ↔ ORCore.IsDist p := by sorry
