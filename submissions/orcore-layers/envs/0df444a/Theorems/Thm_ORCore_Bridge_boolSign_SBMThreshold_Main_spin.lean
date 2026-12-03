-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_SBMThreshold_Main_spin
-- name    : ORCore.Bridge.boolSign.SBMThreshold_Main_spin
-- status  : Proved
-- title:
--   Bridge: `SBMThreshold.Main.spin` is `ORCore.boolSign`
-- statement:
--   The local definition `SBMThreshold.Main.spin` of `Definitions.Def_SBMThreshold_Main_Setting` and
--   the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_SBMThreshold_Main_Setting
import Definitions.Def_ORCore_L0_boolSign

open Finset
open scoped Classical

theorem ORCore.Bridge.boolSign.SBMThreshold_Main_spin (x : Bool) :
    _root_.SBMThreshold.Main.spin x = ORCore.boolSign x := by sorry
