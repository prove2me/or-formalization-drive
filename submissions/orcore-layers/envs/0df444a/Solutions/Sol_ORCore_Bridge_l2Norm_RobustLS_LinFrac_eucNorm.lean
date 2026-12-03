-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RobustLS_LinFrac_eucNorm

import Mathlib
import Definitions.Def_RobustLS_LinFrac_Core
import Definitions.Def_ORCore_L0_l2Norm

open Matrix

theorem solution {ι : Type*} [Fintype ι] (v : ι → ℝ) :
    _root_.RobustLS.LinFrac.eucNorm v = ORCore.l2Norm v :=
  rfl
