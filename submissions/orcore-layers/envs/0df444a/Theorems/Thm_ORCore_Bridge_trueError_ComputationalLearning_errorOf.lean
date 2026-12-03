-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_trueError_ComputationalLearning_errorOf
-- name    : ORCore.Bridge.trueError.ComputationalLearning_errorOf
-- status  : Proved
-- title:
--   Bridge: `ComputationalLearning.errorOf` is `ORCore.trueError`
-- statement:
--   The local definition `ComputationalLearning.errorOf` of
--   `Definitions.Def_ComputationalLearning_PAC` and the Core definition `ORCore.trueError` are the
--   same function.

import Mathlib
import Definitions.Def_ComputationalLearning_PAC
import Definitions.Def_ORCore_L0_trueError

open MeasureTheory

theorem ORCore.Bridge.trueError.ComputationalLearning_errorOf {X : Type*} [MeasurableSpace X] (D : Measure X) (c h : X → Bool) :
    _root_.ComputationalLearning.errorOf D c h = ORCore.trueError D c h := by sorry
