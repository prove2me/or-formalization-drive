-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.TDApprox_Conv_euclNorm

import Mathlib
import Definitions.Def_TDApprox_Conv_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Finset Matrix

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.TDApprox.Conv.euclNorm v = ORCore.l2Norm v :=
  rfl
