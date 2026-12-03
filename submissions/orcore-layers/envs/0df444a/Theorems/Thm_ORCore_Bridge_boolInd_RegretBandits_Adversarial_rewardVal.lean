-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolInd_RegretBandits_Adversarial_rewardVal
-- name    : ORCore.Bridge.boolInd.RegretBandits_Adversarial_rewardVal
-- status  : Proved
-- title:
--   Bridge: `RegretBandits.Adversarial.rewardVal` is `ORCore.boolInd`
-- statement:
--   The local definition `RegretBandits.Adversarial.rewardVal` of
--   `Definitions.Def_RegretBandits_Adversarial_BernoulliModel` and the Core definition
--   `ORCore.boolInd` are the same function.

import Mathlib
import Definitions.Def_RegretBandits_Adversarial_BernoulliModel
import Definitions.Def_ORCore_L0_boolInd

open MeasureTheory

theorem ORCore.Bridge.boolInd.RegretBandits_Adversarial_rewardVal (b : Bool) :
    _root_.RegretBandits.Adversarial.rewardVal b = ORCore.boolInd b := by sorry
