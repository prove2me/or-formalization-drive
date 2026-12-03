-- Prove2me | solution 1 for ORCore.Bridge.dot.WilliamsonShmoys_coverLPCost

import Mathlib
import Definitions.Def_WilliamsonShmoys_SetCoverFrequency
import Definitions.Def_ORCore_L0_dot

open scoped BigOperators

theorem solution {m : ℕ} (w x : Fin m → ℝ) :
    _root_.WilliamsonShmoys.coverLPCost w x = ORCore.dot w x :=
  rfl
