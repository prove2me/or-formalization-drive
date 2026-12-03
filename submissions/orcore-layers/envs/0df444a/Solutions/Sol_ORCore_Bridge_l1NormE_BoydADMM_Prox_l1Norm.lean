-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.BoydADMM_Prox_l1Norm

import Mathlib
import Definitions.Def_BoydADMM_Prox_Basic
import Definitions.Def_ORCore_L0_l1NormE

theorem solution {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    _root_.BoydADMM.Prox.l1Norm x = ORCore.l1NormE x :=
  rfl
