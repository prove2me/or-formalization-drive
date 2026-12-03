-- Prove2me | solution 1 for ORCore.Bridge.dot.Gomory69_MasterFaces_rowEval

import Mathlib
import Definitions.Def_Gomory69_MasterFaces_BasicFeasible
import Definitions.Def_ORCore_L0_dot

theorem solution {κ : Type*} [Fintype κ] (a x : κ → ℝ) :
    _root_.Gomory69.MasterFaces.rowEval a x = ORCore.dot a x :=
  rfl
