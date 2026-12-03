-- Prove2me | solution 1 for ORCore.Bridge.frobInner.HiddenIntSDP_OracleBound_frob

import Mathlib
import Definitions.Def_HiddenIntSDP_OracleBound_Model
import Definitions.Def_ORCore_L0_frobInner

theorem solution {m p : ℕ} (M Q : Matrix (Fin m) (Fin p) ℝ) :
    _root_.HiddenIntSDP.OracleBound.frob M Q = ORCore.frobInner M Q :=
  rfl
