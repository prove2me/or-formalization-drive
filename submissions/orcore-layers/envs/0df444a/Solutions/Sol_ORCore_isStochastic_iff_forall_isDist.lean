-- Prove2me | solution 1 for ORCore.isStochastic_iff_forall_isDist

import Mathlib
import Definitions.Def_ORCore_L0_IsDist
import Definitions.Def_ORCore_L0_IsStochastic

theorem solution
    {α : Type*} [Fintype α] (P : α → α → ℝ) :
    ORCore.IsStochastic P ↔ ∀ a, ORCore.IsDist (P a) :=
  ⟨fun h a => ⟨h.1 a, h.2 a⟩, fun h => ⟨fun a => (h a).1, fun a => (h a).2⟩⟩
