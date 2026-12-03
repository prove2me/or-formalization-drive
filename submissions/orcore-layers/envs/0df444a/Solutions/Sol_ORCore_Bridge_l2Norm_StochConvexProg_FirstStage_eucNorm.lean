-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.StochConvexProg_FirstStage_eucNorm

import Mathlib
import Definitions.Def_StochConvexProg_FirstStage_FirstStage
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory

theorem solution {n : ℕ} (v : Fin n → ℝ) :
    _root_.StochConvexProg.FirstStage.eucNorm v = ORCore.l2Norm v :=
  rfl
