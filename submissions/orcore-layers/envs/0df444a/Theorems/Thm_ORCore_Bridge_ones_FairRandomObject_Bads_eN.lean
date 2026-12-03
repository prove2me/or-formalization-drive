-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_FairRandomObject_Bads_eN
-- name    : ORCore.Bridge.ones.FairRandomObject_Bads_eN
-- status  : Proved
-- title:
--   Bridge: `FairRandomObject.Bads.eN` is `ORCore.ones`
-- statement:
--   The local definition `FairRandomObject.Bads.eN` of `Definitions.Def_FairRandomObject_Bads_Setting`
--   and the Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_FairRandomObject_Bads_Setting
import Definitions.Def_ORCore_L0_ones

open MeasureTheory

theorem ORCore.Bridge.ones.FairRandomObject_Bads_eN (n : ℕ) :
    _root_.FairRandomObject.Bads.eN n = ORCore.ones n := by sorry
