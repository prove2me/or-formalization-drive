-- Prove2me | solution 1 for ORCore.Bridge.boolInd.RegretBandits_Adversarial_rewardVal

import Mathlib
import Definitions.Def_RegretBandits_Adversarial_BernoulliModel
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem solution (b : Bool) :
    _root_.RegretBandits.Adversarial.rewardVal b = ORCore.boolInd b :=
  rfl
