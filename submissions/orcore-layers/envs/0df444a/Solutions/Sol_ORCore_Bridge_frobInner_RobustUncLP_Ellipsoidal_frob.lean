-- Prove2me | solution 1 for ORCore.Bridge.frobInner.RobustUncLP_Ellipsoidal_frob

import Mathlib
import Definitions.Def_RobustUncLP_Ellipsoidal_SystemC
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem solution {m n : ℕ} (X Y : Matrix (Fin m) (Fin n) ℝ) :
    _root_.RobustUncLP.Ellipsoidal.frob X Y = ORCore.frobInner X Y :=
  rfl
