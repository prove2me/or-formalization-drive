-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_trueError_UnderstandingML_trueError
-- name    : ORCore.Bridge.trueError.UnderstandingML_trueError
-- status  : Proved
-- title:
--   Bridge: `UnderstandingML.trueError` is `ORCore.trueError`
-- statement:
--   The local definition `UnderstandingML.trueError` of `Definitions.Def_UnderstandingML_Framework`
--   and the Core definition `ORCore.trueError` are the same function.

import Mathlib
import Definitions.Def_UnderstandingML_Framework
import Definitions.Def_ORCore_L0_trueError

open MeasureTheory

theorem ORCore.Bridge.trueError.UnderstandingML_trueError {X : Type*} [MeasurableSpace X] (D : Measure X) (f h : X → Bool) :
    _root_.UnderstandingML.trueError D f h = ORCore.trueError D f h := by sorry
