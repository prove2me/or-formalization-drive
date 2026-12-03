-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.LassoDantzig_Equivalence_euclNorm

import Mathlib
import Definitions.Def_LassoDantzig_Equivalence_Model
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.Equivalence.euclNorm v = ORCore.l2Norm v :=
  rfl
