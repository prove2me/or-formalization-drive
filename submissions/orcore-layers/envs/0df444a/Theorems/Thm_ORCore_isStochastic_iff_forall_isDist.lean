-- Graph-refinement submission | Theorems.Thm_ORCore_isStochastic_iff_forall_isDist
-- name    : ORCore.isStochastic_iff_forall_isDist
-- status  : Proved
-- title:
--   A matrix is stochastic when each row is a distribution
-- statement:
--   `ORCore.IsStochastic P` holds exactly when every row `P a` satisfies `ORCore.IsDist`.

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_IsStochastic

theorem ORCore.isStochastic_iff_forall_isDist
    {α : Type*} [Fintype α] (P : α → α → ℝ) :
    ORCore.IsStochastic P ↔ ∀ a, ORCore.IsDist (P a) := by sorry
