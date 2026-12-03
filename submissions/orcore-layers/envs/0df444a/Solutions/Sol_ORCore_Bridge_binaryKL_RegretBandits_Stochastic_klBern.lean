-- Prove2me | solution 1 for ORCore.Bridge.binaryKL.RegretBandits_Stochastic_klBern

import Mathlib
import Definitions.Def_RegretBandits_Stochastic_klBernoulli
import Definitions.Def_ORCore_L0_binaryKL

theorem solution (p q : ℝ) :
    _root_.RegretBandits.Stochastic.klBern p q = ORCore.binaryKL p q :=
  rfl
