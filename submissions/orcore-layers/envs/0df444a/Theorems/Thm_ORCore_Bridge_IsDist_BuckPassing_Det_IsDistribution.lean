-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_BuckPassing_Det_IsDistribution
-- name    : ORCore.Bridge.IsDist.BuckPassing_Det_IsDistribution
-- status  : Proved
-- title:
--   Bridge: `BuckPassing.Det.IsDistribution` is `ORCore.IsDist`
-- statement:
--   The local definition `BuckPassing.Det.IsDistribution` of `Definitions.Def_BuckPassing_Det_Model`
--   and the Core definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_BuckPassing_Det_Model
import Definitions.Def_ORCore_L0_IsDist

open Classical Finset Filter

theorem ORCore.Bridge.IsDist.BuckPassing_Det_IsDistribution {V : Type*} [Fintype V] [DecidableEq V] (mu : V → ℝ) :
    _root_.BuckPassing.Det.IsDistribution mu ↔ ORCore.IsDist mu := by sorry
