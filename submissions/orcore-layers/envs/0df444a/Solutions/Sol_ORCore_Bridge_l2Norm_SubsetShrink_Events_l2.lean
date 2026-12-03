-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.SubsetShrink_Events_l2

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.l2 v = ORCore.l2Norm v :=
  rfl
