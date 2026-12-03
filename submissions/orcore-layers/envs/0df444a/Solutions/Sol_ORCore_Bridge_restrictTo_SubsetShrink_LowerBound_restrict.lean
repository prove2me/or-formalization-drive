-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.SubsetShrink_LowerBound_restrict

import Mathlib
import Definitions.Def_SubsetShrink_LowerBound_Model
import Definitions.Def_ORCore_L0_restrictTo

open MeasureTheory ProbabilityTheory

theorem solution {p : ℕ} (β : Fin p → ℝ) (I : Finset (Fin p)) :
    _root_.SubsetShrink.LowerBound.restrict β I = ORCore.restrictTo I β :=
  rfl
