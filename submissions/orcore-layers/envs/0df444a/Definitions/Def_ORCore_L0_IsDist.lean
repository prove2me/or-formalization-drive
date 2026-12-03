-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsDist
-- name    : ORCore_L0_IsDist
-- status  : Definition
-- title:
--   IsDist: the shared form of 30 local definitions (30 files, 60 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 30 definitions of the base
--   snapshot, written in 30 definition files under names such as `IsDist`, `IsProbVec`,
--   `IsDistribution`, `IsStateDist`. Text taken from `AGT.IsLottery` in `Definitions.Def_agt_games`.

import Mathlib

open Finset

namespace ORCore

noncomputable section

/-- Shared form of 30 local definitions (`IsDist`, `IsProbVec`, `IsDistribution`, `IsStateDist`). -/
def IsDist {α : Type*} [Fintype α] (p : α → ℝ) : Prop :=
  (∀ a, 0 ≤ p a) ∧ ∑ a, p a = 1

end

end ORCore
