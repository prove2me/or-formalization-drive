-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RobustRegLasso_WorstCaseExp_l2norm

import Mathlib
import Definitions.Def_RobustRegLasso_WorstCaseExp_Basic
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem solution {k : ℕ} (v : Fin k → ℝ) :
    _root_.RobustRegLasso.WorstCaseExp.l2norm v = ORCore.l2Norm v :=
  rfl
