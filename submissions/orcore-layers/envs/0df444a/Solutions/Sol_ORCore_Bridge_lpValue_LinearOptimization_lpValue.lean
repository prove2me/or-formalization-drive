-- Prove2me | solution 1 for ORCore.Bridge.lpValue.LinearOptimization_lpValue

import Mathlib
import Definitions.Def_Polyhedron
import Definitions.Def_ORCore_L0_lpValue

open Matrix

theorem solution {n : ℕ} (c : Fin n → ℝ) (S : Set (Fin n → ℝ)) :
    _root_.LinearOptimization.lpValue c S = ORCore.lpValue c S :=
  rfl
