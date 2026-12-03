-- Prove2me | solution 1 for ORCore.Bridge.sumOn.WilliamsonShmoys_coverCost

import Mathlib
import Definitions.Def_WilliamsonShmoys_SetCoverFrequency
import Definitions.Def_ORCore_L0_sumOn

open scoped BigOperators

theorem solution {m : ℕ} (w : Fin m → ℝ) (C : Finset (Fin m)) :
    _root_.WilliamsonShmoys.coverCost w C = ORCore.sumOn w C :=
  rfl
