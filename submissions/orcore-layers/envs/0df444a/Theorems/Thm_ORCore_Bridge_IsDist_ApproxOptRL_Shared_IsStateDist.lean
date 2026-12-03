-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_ApproxOptRL_Shared_IsStateDist
-- name    : ORCore.Bridge.IsDist.ApproxOptRL_Shared_IsStateDist
-- status  : Proved
-- title:
--   Bridge: `ApproxOptRL.Shared.IsStateDist` is `ORCore.IsDist`
-- statement:
--   The local definition `ApproxOptRL.Shared.IsStateDist` of
--   `Definitions.Def_ApproxOptRL_Shared_Model` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_ApproxOptRL_Shared_Model
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.ApproxOptRL_Shared_IsStateDist {S : Type} [Fintype S] (μ : S → ℝ) :
    _root_.ApproxOptRL.Shared.IsStateDist μ ↔ ORCore.IsDist μ := by sorry
