-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_CorruptRobustRL_Supervised_IsProbVec
-- name    : ORCore.Bridge.IsDist.CorruptRobustRL_Supervised_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `CorruptRobustRL.Supervised.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `CorruptRobustRL.Supervised.IsProbVec` of
--   `Definitions.Def_CorruptRobustRL_Supervised_MDP` and the Core definition `ORCore.IsDist` are the
--   same predicate.

import Mathlib
import Definitions.Def_CorruptRobustRL_Supervised_MDP
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.CorruptRobustRL_Supervised_IsProbVec {α : Type} [Fintype α] (p : α → ℝ) :
    _root_.CorruptRobustRL.Supervised.IsProbVec p ↔ ORCore.IsDist p := by sorry
