-- Prove2me | solution 1 for ORCore.Bridge.maxVal.RobinsonFP_Convergence_vmax

import Mathlib
import Definitions.Def_RobinsonFP_Convergence_VectorSystem
import Definitions.Def_ORCore_L0_maxVal

theorem solution {ι : Type*} [Fintype ι] [Nonempty ι] (w : ι → ℝ) :
    _root_.RobinsonFP.Convergence.vmax w = ORCore.maxVal w :=
  rfl
