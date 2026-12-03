-- Prove2me | solution 1 for ORCore.isRowStochastic_iff_forall_isDist

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_IsRowStochastic

theorem solution
    {α β : Type*} [Fintype β] (π : α → β → ℝ) :
    ORCore.IsRowStochastic π ↔ ∀ a, ORCore.IsDist (π a) :=
  Iff.rfl
