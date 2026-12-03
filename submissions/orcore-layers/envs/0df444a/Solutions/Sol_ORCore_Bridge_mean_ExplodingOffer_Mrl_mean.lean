-- Prove2me | solution 1 for ORCore.Bridge.mean.ExplodingOffer_Mrl_mean

import Mathlib
import Definitions.Def_ExplodingOffer_Mrl_Model
import Definitions.Def_ORCore_L0_mean

open MeasureTheory

theorem solution (μ : Measure ℝ) :
    _root_.ExplodingOffer.Mrl.mean μ = ORCore.mean μ :=
  rfl
