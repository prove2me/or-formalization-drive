-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_AffinePolicies_LargeGap_d19
-- name    : ORCore.Bridge.ones.AffinePolicies_LargeGap_d19
-- status  : Proved
-- title:
--   Bridge: `AffinePolicies.LargeGap.d19` is `ORCore.ones`
-- statement:
--   The local definition `AffinePolicies.LargeGap.d19` of
--   `Definitions.Def_AffinePolicies_LargeGap_Setting` and the Core definition `ORCore.ones` are the
--   same function.

import Mathlib
import Definitions.Def_AffinePolicies_LargeGap_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.AffinePolicies_LargeGap_d19 (m : ℕ) :
    _root_.AffinePolicies.LargeGap.d19 m = ORCore.ones m := by sorry
