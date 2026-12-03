-- Prove2me | solution 1 for ORCore.Bridge.IsMixed.TimeDepFolk_Asymptotic_IsMixed

import Mathlib
import Definitions.Def_TimeDepFolk_Asymptotic_Model
import Definitions.Def_ORCore_L1_IsMixed

open Finset

theorem solution {I : Type*} [Fintype I] [DecidableEq I] {A : I → Type*} [∀ i, Fintype (A i)] [∀ i, DecidableEq (A i)] (μ : ∀ j, A j → ℝ) :
    _root_.TimeDepFolk.Asymptotic.IsMixed μ ↔ ORCore.IsMixed μ :=
  Iff.rfl
