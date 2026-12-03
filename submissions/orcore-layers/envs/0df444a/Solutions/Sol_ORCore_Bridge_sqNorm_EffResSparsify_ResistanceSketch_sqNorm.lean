-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.EffResSparsify_ResistanceSketch_sqNorm

import Mathlib
import Definitions.Def_EffResSparsify_ResistanceSketch_Graph
import Definitions.Def_ORCore_L0_sqNorm

open Matrix

theorem solution {ι : Type*} [Fintype ι] (y : ι → ℝ) :
    _root_.EffResSparsify.ResistanceSketch.sqNorm y = ORCore.sqNorm y :=
  rfl
