-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.RobustRegLasso_WorstCaseExp_l1norm

import Mathlib
import Definitions.Def_RobustRegLasso_WorstCaseExp_Basic
import Definitions.Def_ORCore_L0_l1Norm

open MeasureTheory

theorem solution {m : ℕ} (x : Fin m → ℝ) :
    _root_.RobustRegLasso.WorstCaseExp.l1norm x = ORCore.l1Norm x :=
  rfl
