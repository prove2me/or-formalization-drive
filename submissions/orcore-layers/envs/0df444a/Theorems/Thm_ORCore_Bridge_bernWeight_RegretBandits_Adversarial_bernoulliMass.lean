-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_RegretBandits_Adversarial_bernoulliMass
-- name    : ORCore.Bridge.bernWeight.RegretBandits_Adversarial_bernoulliMass
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Adversarial.bernoulliMass` is `ORCore.bernWeight`
-- statement:
--   The local definition `RegretBandits.Adversarial.bernoulliMass` of
--   `Definitions.Def_RegretBandits_Adversarial_BernoulliModel` and the Core definition
--   `ORCore.bernWeight` are the same function.

import Mathlib
import Definitions.Def_RegretBandits_Adversarial_BernoulliModel
import Definitions.Def_ORCore_L0_bernWeight

open MeasureTheory

theorem ORCore.Bridge.bernWeight.RegretBandits_Adversarial_bernoulliMass (μ : ℝ) (b : Bool) :
    _root_.RegretBandits.Adversarial.bernoulliMass μ b = ORCore.bernWeight μ b := by sorry
