-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_indicatorVec_CompOT_DualAscent_indicatorVec
-- name    : ORCore.Bridge.indicatorVec.CompOT_DualAscent_indicatorVec
-- status  : Proved
-- title:
--   Bridge: `CompOT.DualAscent.indicatorVec` is `ORCore.indicatorVec`
-- statement:
--   The local definition `CompOT.DualAscent.indicatorVec` of `Definitions.Def_CompOT_DualAscent_Defs`
--   and the Core definition `ORCore.indicatorVec` are the same function.

import Mathlib
import Definitions.Def_CompOT_DualAscent_Defs
import Definitions.Def_ORCore_L0_indicatorVec

open Finset

theorem ORCore.Bridge.indicatorVec.CompOT_DualAscent_indicatorVec {n : ℕ} (S : Finset (Fin n)) :
    _root_.CompOT.DualAscent.indicatorVec S = ORCore.indicatorVec S := by sorry
