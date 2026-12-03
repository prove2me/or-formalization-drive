-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.SubsetShrink_Events_l1

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory ProbabilityTheory

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.l1 v = ORCore.l1Norm v :=
  rfl
