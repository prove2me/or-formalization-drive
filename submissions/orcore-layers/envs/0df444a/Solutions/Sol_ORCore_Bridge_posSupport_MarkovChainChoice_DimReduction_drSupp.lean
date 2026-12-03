-- Prove2me | solution 1 for ORCore.Bridge.posSupport.MarkovChainChoice_DimReduction_drSupp

import Mathlib
import Definitions.Def_MarkovChainChoice_DimReduction_Algorithm
import Definitions.Def_ORCore_L0_posSupport

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.MarkovChainChoice.DimReduction.drSupp x = ORCore.posSupport x :=
  rfl
