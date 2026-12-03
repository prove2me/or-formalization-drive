-- Graph-refinement submission | Definitions.Def_ORCore_L0_IsRowStochastic
-- name    : ORCore_L0_IsRowStochastic
-- status  : Definition
-- title:
--   IsRowStochastic: the shared form of 2 local definitions (2 files, 11 works)
-- statement:
--   Layer 0 of the layered Core. This definition has the same body as 2 definitions of the base
--   snapshot, written in 2 definition files under names such as `IsPolicy`. Text taken from
--   `FoundationsML.ReinforcementLearning.IsPolicy` in
--   `Definitions.Def_FoundationsML_ReinforcementLearning_IsPolicy`.

import Mathlib

namespace ORCore

noncomputable section

/-- Shared form of 2 local definitions (`IsPolicy`). -/
def IsRowStochastic {S A : Type*} [Fintype A] (π : S → A → ℝ) : Prop :=
  ∀ s : S, (∀ a : A, 0 ≤ π s a) ∧ ∑ a : A, π s a = 1

end

end ORCore
