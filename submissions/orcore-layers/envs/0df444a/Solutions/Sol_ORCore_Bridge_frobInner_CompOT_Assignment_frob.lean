-- Prove2me | solution 1 for ORCore.Bridge.frobInner.CompOT_Assignment_frob

import Mathlib
import Definitions.Def_CompOT_Assignment_Defs
import Definitions.Def_ORCore_L0_frobInner

theorem solution {n m : ℕ} (C P : Matrix (Fin n) (Fin m) ℝ) :
    _root_.CompOT.Assignment.frob C P = ORCore.frobInner C P :=
  rfl
