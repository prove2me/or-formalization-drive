-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.BoydADMM_ModelFit_l1norm

import Mathlib
import Definitions.Def_BoydADMM_ModelFit_Basic
import Definitions.Def_ORCore_L0_l1NormE

open Matrix

theorem solution {n : ℕ} (x : EuclideanSpace ℝ (Fin n)) :
    _root_.BoydADMM.ModelFit.l1norm x = ORCore.l1NormE x :=
  rfl
