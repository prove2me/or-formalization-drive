-- Prove2me | solution 1 for ORCore.Bridge.mean.LootBox_TB_mean

import Mathlib
import Definitions.Def_LootBox_TB_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem solution (F : Measure ℝ) :
    _root_.LootBox.TB.mean F = ORCore.mean F :=
  rfl
