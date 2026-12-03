-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.TSTutorial_KnownStandard_prior

import Mathlib
import Definitions.Def_TSTutorial_KnownStandard_Setting
import Definitions.Def_ORCore_L0_bernWeight

theorem solution (p₀ : ℝ) (θ : Bool) :
    _root_.TSTutorial.KnownStandard.prior p₀ θ = ORCore.bernWeight p₀ θ :=
  rfl
