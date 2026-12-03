-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.CandesTao_Decoding_l2Norm

import Mathlib
import Definitions.Def_CandesTao_Decoding_Norms
import Definitions.Def_ORCore_L0_l2Norm

theorem solution {n : ℕ} (x : Fin n → ℝ) :
    _root_.CandesTao.Decoding.l2Norm x = ORCore.l2Norm x :=
  rfl
