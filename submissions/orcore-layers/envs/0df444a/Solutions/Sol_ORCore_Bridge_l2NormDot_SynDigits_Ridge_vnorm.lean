-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.SynDigits_Ridge_vnorm

import Mathlib
import Definitions.Def_SynDigits_Ridge_Model
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix

theorem solution {k : ℕ} (x : Fin k → ℝ) :
    _root_.SynDigits.Ridge.vnorm x = ORCore.l2NormDot x :=
  rfl
