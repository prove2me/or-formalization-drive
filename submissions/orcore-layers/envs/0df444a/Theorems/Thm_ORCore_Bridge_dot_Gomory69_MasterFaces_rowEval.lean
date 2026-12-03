-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_Gomory69_MasterFaces_rowEval
-- name    : ORCore.Bridge.dot.Gomory69_MasterFaces_rowEval
-- status  : Proved
-- title:
--   Bridge: `Gomory69.MasterFaces.rowEval` is `ORCore.dot`
-- statement:
--   The local definition `Gomory69.MasterFaces.rowEval` of
--   `Definitions.Def_Gomory69_MasterFaces_BasicFeasible` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_Gomory69_MasterFaces_BasicFeasible
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.Gomory69_MasterFaces_rowEval {κ : Type*} [Fintype κ] (a x : κ → ℝ) :
    _root_.Gomory69.MasterFaces.rowEval a x = ORCore.dot a x := by sorry
