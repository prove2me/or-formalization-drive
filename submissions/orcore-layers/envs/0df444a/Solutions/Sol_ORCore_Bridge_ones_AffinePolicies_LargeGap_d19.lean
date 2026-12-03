-- Prove2me | solution 1 for ORCore.Bridge.ones.AffinePolicies_LargeGap_d19

import Mathlib
import Definitions.Def_AffinePolicies_LargeGap_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (m : ℕ) :
    _root_.AffinePolicies.LargeGap.d19 m = ORCore.ones m :=
  rfl
