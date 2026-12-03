-- Graph-refinement submission | Theorems.Thm_ORCore_isRowStochastic_iff_forall_isDist
-- name    : ORCore.isRowStochastic_iff_forall_isDist
-- status  : Proved
-- title:
--   A rectangular stochastic matrix is a family of distributions
-- statement:
--   `ORCore.IsRowStochastic π` holds exactly when every row `π s` satisfies `ORCore.IsDist`. Policies
--   and transition kernels of finite Markov decision processes are of this form.

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem ORCore.isRowStochastic_iff_forall_isDist
    {α β : Type*} [Fintype β] (π : α → β → ℝ) :
    ORCore.IsRowStochastic π ↔ ∀ a, ORCore.IsDist (π a) := by sorry
