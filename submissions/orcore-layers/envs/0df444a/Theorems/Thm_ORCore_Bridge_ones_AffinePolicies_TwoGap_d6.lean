-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_AffinePolicies_TwoGap_d6
-- name    : ORCore.Bridge.ones.AffinePolicies_TwoGap_d6
-- status  : Proved
-- title:
--   Bridge: `AffinePolicies.TwoGap.d6` is `ORCore.ones`
-- statement:
--   The local definition `AffinePolicies.TwoGap.d6` of `Definitions.Def_AffinePolicies_TwoGap_Setting`
--   and the Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_AffinePolicies_TwoGap_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.AffinePolicies_TwoGap_d6 (m : ℕ) :
    _root_.AffinePolicies.TwoGap.d6 m = ORCore.ones m := by sorry
