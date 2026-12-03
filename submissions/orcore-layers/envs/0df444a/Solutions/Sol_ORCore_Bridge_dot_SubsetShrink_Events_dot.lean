-- Prove2me | solution 1 for ORCore.Bridge.dot.SubsetShrink_Events_dot

import Mathlib
import Definitions.Def_SubsetShrink_Events_Model
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory

theorem solution {n : ℕ} (a b : Fin n → ℝ) :
    _root_.SubsetShrink.Events.dot a b = ORCore.dot a b :=
  rfl
