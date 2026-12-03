-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.MIQPInNP_SmallSol_euclidNorm

import Mathlib
import Definitions.Def_MIQPInNP_SmallSol_Setting
import Definitions.Def_ORCore_L0_l2Norm

open scoped BigOperators Pointwise

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.MIQPInNP.SmallSol.euclidNorm x = ORCore.l2Norm x :=
  rfl
