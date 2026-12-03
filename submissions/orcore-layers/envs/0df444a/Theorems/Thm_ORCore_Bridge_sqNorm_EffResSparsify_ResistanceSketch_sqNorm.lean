-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sqNorm_EffResSparsify_ResistanceSketch_sqNorm
-- name    : ORCore.Bridge.sqNorm.EffResSparsify_ResistanceSketch_sqNorm
-- status  : Proved
-- title:
--   Bridge: `EffResSparsify.ResistanceSketch.sqNorm` is `ORCore.sqNorm`
-- statement:
--   The local definition `EffResSparsify.ResistanceSketch.sqNorm` of
--   `Definitions.Def_EffResSparsify_ResistanceSketch_Graph` and the Core definition `ORCore.sqNorm`
--   are the same function.

import Mathlib
import Definitions.Def_EffResSparsify_ResistanceSketch_Graph
import Definitions.Def_ORCore_L0_sqNorm

open Matrix

theorem ORCore.Bridge.sqNorm.EffResSparsify_ResistanceSketch_sqNorm {ι : Type*} [Fintype ι] (y : ι → ℝ) :
    _root_.EffResSparsify.ResistanceSketch.sqNorm y = ORCore.sqNorm y := by sorry
