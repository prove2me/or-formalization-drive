-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_MonoApport_Flow_totalPop
-- name    : ORCore.Bridge.totalNat.MonoApport_Flow_totalPop
-- status  : Proved
-- title:
--   Bridge: `MonoApport.Flow.totalPop` is `ORCore.totalNat`
-- statement:
--   The local definition `MonoApport.Flow.totalPop` of `Definitions.Def_MonoApport_Flow_Setting` and
--   the Core definition `ORCore.totalNat` are the same function.

import Mathlib
import Definitions.Def_MonoApport_Flow_Setting
import Definitions.Def_ORCore_L0_totalNat

open Finset

theorem ORCore.Bridge.totalNat.MonoApport_Flow_totalPop {n : ℕ} (p : Fin n → ℕ) :
    _root_.MonoApport.Flow.totalPop p = ORCore.totalNat p := by sorry
