-- Prove2me | solution 1 for ORCore.Bridge.binaryKL.BanditAlgorithm_bernoulliRelativeEntropy

import Mathlib
import Definitions.Def_bernoulliRelativeEntropy
import Definitions.Def_ORCore_L0_binaryKL

open MeasureTheory ProbabilityTheory

theorem solution (p q : ℝ) :
    _root_.BanditAlgorithm.bernoulliRelativeEntropy p q = ORCore.binaryKL p q :=
  rfl
