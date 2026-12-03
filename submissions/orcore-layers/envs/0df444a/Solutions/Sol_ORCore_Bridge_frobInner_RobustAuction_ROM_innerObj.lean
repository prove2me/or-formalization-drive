-- Prove2me | solution 1 for ORCore.Bridge.frobInner.RobustAuction_ROM_innerObj

import Mathlib
import Definitions.Def_RobustAuction_ROM_Mechanism
import Definitions.Def_ORCore_L0_frobInner

open Finset Classical

theorem solution {n m : ℕ} (v x : Fin n → Fin m → ℝ) :
    _root_.RobustAuction.ROM.innerObj v x = ORCore.frobInner x v :=
  rfl
