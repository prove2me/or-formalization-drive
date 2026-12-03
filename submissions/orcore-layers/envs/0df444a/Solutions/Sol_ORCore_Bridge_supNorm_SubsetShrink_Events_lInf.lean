-- Prove2me | solution 1 for ORCore.Bridge.supNorm.SubsetShrink_Events_lInf

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem solution {m : ℕ} (v : Fin m → ℝ) :
    _root_.SubsetShrink.Events.lInf v = ORCore.supNorm v :=
  rfl
