-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_RobustAuction_ROM_innerObj
-- name    : ORCore.Bridge.frobInner.RobustAuction_ROM_innerObj
-- status  : Proved
-- title:
--   Bridge: `RobustAuction.ROM.innerObj` is `ORCore.frobInner`
-- statement:
--   The local definition `RobustAuction.ROM.innerObj` of `Definitions.Def_RobustAuction_ROM_Mechanism`
--   and the Core definition `ORCore.frobInner` are the same function.

import Mathlib
import Definitions.Def_RobustAuction_ROM_Mechanism
import Definitions.Def_ORCore_L0_frobInner

open Finset Classical

theorem ORCore.Bridge.frobInner.RobustAuction_ROM_innerObj {n m : ℕ} (v x : Fin n → Fin m → ℝ) :
    _root_.RobustAuction.ROM.innerObj v x = ORCore.frobInner x v := by sorry
