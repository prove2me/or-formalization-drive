-- Prove2me | solution 1 for ORCore.Bridge.indicatorVec.CompOT_DualAscent_indicatorVec

import Mathlib
import Definitions.Def_CompOT_DualAscent_Defs
import Definitions.Def_ORCore_L0_indicatorVec

open Finset

theorem solution {n : ℕ} (S : Finset (Fin n)) :
    _root_.CompOT.DualAscent.indicatorVec S = ORCore.indicatorVec S :=
  rfl
