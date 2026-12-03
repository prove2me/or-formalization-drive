-- Prove2me | solution 1 for ORCore.Bridge.IsDist.ApproxOptRL_Shared_IsStateDist

import Mathlib
import Definitions.Def_ApproxOptRL_Shared_Model
import Definitions.Def_ORCore_L0_IsDist

theorem solution {S : Type} [Fintype S] (μ : S → ℝ) :
    _root_.ApproxOptRL.Shared.IsStateDist μ ↔ ORCore.IsDist μ :=
  Iff.rfl
