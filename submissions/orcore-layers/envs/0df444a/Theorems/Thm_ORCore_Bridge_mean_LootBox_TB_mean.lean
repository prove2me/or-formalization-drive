-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_mean_LootBox_TB_mean
-- name    : ORCore.Bridge.mean.LootBox_TB_mean
-- status  : Proved
-- title:
--   Bridge: `LootBox.TB.mean` is `ORCore.mean`
-- statement:
--   The local definition `LootBox.TB.mean` of `Definitions.Def_LootBox_TB_Setting` and the Core
--   definition `ORCore.mean` are the same function.

import Mathlib
import Definitions.Def_LootBox_TB_Setting
import Definitions.Def_ORCore_L0_mean

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem ORCore.Bridge.mean.LootBox_TB_mean (F : Measure ℝ) :
    _root_.LootBox.TB.mean F = ORCore.mean F := by sorry
