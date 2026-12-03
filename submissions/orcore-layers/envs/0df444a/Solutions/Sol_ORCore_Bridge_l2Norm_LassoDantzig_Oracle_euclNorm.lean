-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.LassoDantzig_Oracle_euclNorm

import Mathlib
import Definitions.Def_LassoDantzig_Oracle_Model
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.LassoDantzig.Oracle.euclNorm v = ORCore.l2Norm v :=
  rfl
