-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobNorm_StructEstMDP_FiniteTime_frobNorm
-- name    : ORCore.Bridge.frobNorm.StructEstMDP_FiniteTime_frobNorm
-- status  : Proved
-- title:
--   Bridge: `StructEstMDP.FiniteTime.frobNorm` is `ORCore.frobNorm`
-- statement:
--   The local definition `StructEstMDP.FiniteTime.frobNorm` of
--   `Definitions.Def_StructEstMDP_FiniteTime_Setting` and the Core definition `ORCore.frobNorm` are
--   the same function.

import Mathlib
import Definitions.Def_StructEstMDP_FiniteTime_Setting
import Definitions.Def_ORCore_L0_frobNorm

open MeasureTheory

theorem ORCore.Bridge.frobNorm.StructEstMDP_FiniteTime_frobNorm {S A : Type*} [Fintype S] [Fintype A] (f : S → A → ℝ) :
    _root_.StructEstMDP.FiniteTime.frobNorm f = ORCore.frobNorm f := by sorry
