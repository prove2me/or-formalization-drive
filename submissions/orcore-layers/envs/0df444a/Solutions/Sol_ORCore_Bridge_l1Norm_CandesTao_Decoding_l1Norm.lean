-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.CandesTao_Decoding_l1Norm

import Mathlib
import Definitions.Def_CandesTao_Decoding_Norms
import Definitions.Def_ORCore_L0_l1Norm

theorem solution {m : ℕ} (c : Fin m → ℝ) :
    _root_.CandesTao.Decoding.l1Norm c = ORCore.l1Norm c :=
  rfl
