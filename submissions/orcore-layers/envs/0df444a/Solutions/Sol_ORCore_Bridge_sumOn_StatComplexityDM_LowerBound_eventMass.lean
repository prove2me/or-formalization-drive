-- Prove2me | solution 1 for ORCore.Bridge.sumOn.StatComplexityDM_LowerBound_eventMass

import Mathlib
import Definitions.Def_StatComplexityDM_LowerBound_History
import Definitions.Def_ORCore_L0_sumOn

theorem solution {Y : Type*} (P : Y → ℝ) (A : Finset Y) :
    _root_.StatComplexityDM.LowerBound.eventMass P A = ORCore.sumOn P A :=
  rfl
