-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.RegretBandits_Adversarial_bernoulliMass

import Mathlib
import Definitions.Def_RegretBandits_Adversarial_BernoulliModel
import Definitions.Def_ORCore_L0_bernWeight

open MeasureTheory

theorem solution (μ : ℝ) (b : Bool) :
    _root_.RegretBandits.Adversarial.bernoulliMass μ b = ORCore.bernWeight μ b :=
  rfl
