-- Prove2me | solution 1 for ORCore.Bridge.l1NormE.SemilinearHJ_Verification_l1

import Mathlib
import Definitions.Def_SemilinearHJ_Verification_Setting
import Definitions.Def_ORCore_L0_l1NormE

open scoped ENNReal MeasureTheory ContDiff

theorem solution {n : ℕ} (v : _root_.SemilinearHJ.Verification.E n) :
    _root_.SemilinearHJ.Verification.l1 v = ORCore.l1NormE v :=
  rfl
