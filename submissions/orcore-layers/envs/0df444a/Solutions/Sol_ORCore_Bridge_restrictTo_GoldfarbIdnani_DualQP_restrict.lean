-- Prove2me | solution 1 for ORCore.Bridge.restrictTo.GoldfarbIdnani_DualQP_restrict

import Mathlib
import Definitions.Def_GoldfarbIdnani_DualQP_QP
import Definitions.Def_ORCore_L0_restrictTo

open Matrix

theorem solution {m : ℕ} (S : Finset (Fin m)) (v : Fin m → ℝ) :
    _root_.GoldfarbIdnani.DualQP.restrict S v = ORCore.restrictTo S v :=
  rfl
