-- Prove2me | solution 1 for ORCore.Bridge.totalNat.MonoApport_Flow_totalPop

import Mathlib
import Definitions.Def_MonoApport_Flow_Setting
import Definitions.Def_ORCore_L0_totalNat

open Finset

theorem solution {n : ℕ} (p : Fin n → ℕ) :
    _root_.MonoApport.Flow.totalPop p = ORCore.totalNat p :=
  rfl
