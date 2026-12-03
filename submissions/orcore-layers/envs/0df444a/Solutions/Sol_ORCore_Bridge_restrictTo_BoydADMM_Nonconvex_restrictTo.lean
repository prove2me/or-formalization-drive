-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.BoydADMM_Nonconvex_restrictTo

import Mathlib
import Definitions.Def_BoydADMM_Nonconvex_ProjectionBasics
import Definitions.Def_ORCore_L0_restrictTo

theorem solution {n : ℕ} (I : Finset (Fin n)) (v : Fin n → ℝ) :
    _root_.BoydADMM.Nonconvex.restrictTo I v = ORCore.restrictTo I v :=
  rfl
