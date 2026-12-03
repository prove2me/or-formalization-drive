-- Prove2me | solution 1 for ORCore.Bridge.lpValue.UCConvexHull_OneUC_supportInf

import Mathlib
import Definitions.Def_UCConvexHull_OneUC_HullTools
import Definitions.Def_ORCore_L0_lpValue

theorem solution {n : ℕ} (S : Set (Fin n → ℝ)) (c : Fin n → ℝ) :
    _root_.UCConvexHull.OneUC.supportInf S c = ORCore.lpValue c S :=
  rfl
