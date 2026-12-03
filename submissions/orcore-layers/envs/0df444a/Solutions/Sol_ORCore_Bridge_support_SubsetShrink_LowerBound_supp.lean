-- Prove2me | solution 1 for ORCore.Bridge.support.SubsetShrink_LowerBound_supp

import Mathlib
import Definitions.Def_SubsetShrink_LowerBound_Model
import Definitions.Def_ORCore_L0_support

open MeasureTheory ProbabilityTheory

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.LowerBound.supp v = ORCore.support v :=
  rfl
