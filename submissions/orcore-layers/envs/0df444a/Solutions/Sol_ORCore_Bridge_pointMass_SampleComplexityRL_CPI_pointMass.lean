-- Prove2me | solution 1 for ORCore.Bridge.pointMass.SampleComplexityRL_CPI_pointMass

import Mathlib
import Definitions.Def_SampleComplexityRL_CPI_ExactCPI
import Definitions.Def_ORCore_L0_pointMass

theorem solution {S : Type} [DecidableEq S] (s₀ : S) :
    _root_.SampleComplexityRL.CPI.pointMass s₀ = ORCore.pointMass s₀ :=
  rfl
