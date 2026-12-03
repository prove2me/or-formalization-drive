-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RobustOpt2009_Quadratic_euclidNorm

import Mathlib
import Definitions.Def_RobustOpt2009_Quadratic_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix
open scoped BigOperators

theorem solution {d : ℕ} (x : Fin d → ℝ) :
    _root_.RobustOpt2009.Quadratic.euclidNorm x = ORCore.l2Norm x :=
  rfl
