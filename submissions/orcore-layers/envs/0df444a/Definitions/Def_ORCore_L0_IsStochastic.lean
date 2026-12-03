-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsStochastic
-- name    : ORCore_L0_IsStochastic
-- status  : Definition
-- title:
--   IsStochastic: the shared form of 10 local definitions (10 files, 21 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 10 definitions of the base
--   snapshot, written in 10 definition files under names such as `IsStochastic`, `IsMarkovMatrix`,
--   `IsRoutingMatrix`, `Stoch`. Text taken from `ObsCostMDP.WellPosed.IsStochastic` in
--   `Definitions.Def_ObsCostMDP_WellPosed_OCM`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 10 local definitions (`IsStochastic`, `IsMarkovMatrix`, `IsRoutingMatrix`, `Stoch`). -/
def IsStochastic {X : Type*} [Fintype X] (P : Matrix X X ℝ) : Prop :=
  (∀ x y, 0 ≤ P x y) ∧ ∀ x, ∑ y, P x y = 1

end

end ORCore
