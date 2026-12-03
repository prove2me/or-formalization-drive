-- Prove2me | solution 1 for ORCore.Bridge.IsDist.BlottoLP_Flow_IsMixed

import Mathlib
import Definitions.Def_BlottoLP_Flow_ZeroSum
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem solution {α : Type*} [Fintype α] (σ : α → ℝ) :
    _root_.BlottoLP.Flow.IsMixed σ ↔ ORCore.IsDist σ :=
  Iff.rfl
