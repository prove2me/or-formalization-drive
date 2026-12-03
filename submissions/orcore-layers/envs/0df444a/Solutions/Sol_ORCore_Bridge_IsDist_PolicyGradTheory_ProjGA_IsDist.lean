-- Prove2me | solution 1 for ORCore.Bridge.IsDist.PolicyGradTheory_ProjGA_IsDist

import Mathlib
import Definitions.Def_PolicyGradTheory_ProjGA_MDP
import Definitions.Def_ORCore_L0_IsDist

theorem solution {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.PolicyGradTheory.ProjGA.IsDist μ ↔ ORCore.IsDist μ :=
  Iff.rfl
