-- Prove2me | solution 1 for ORCore.Bridge.maxVal.InfoRelaxTS_Gap_maxArm

import Mathlib
import Definitions.Def_InfoRelaxTS_Gap_Setting
import Definitions.Def_ORCore_L0_maxVal

open MeasureTheory ProbabilityTheory

theorem solution {K : ℕ} [NeZero K] (f : Fin K → ℝ) :
    _root_.InfoRelaxTS.Gap.maxArm f = ORCore.maxVal f :=
  rfl
