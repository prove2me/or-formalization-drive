-- Prove2me | solution 1 for ORCore.Bridge.ones.AffinePolicies_TwoGap_d6

import Mathlib
import Definitions.Def_AffinePolicies_TwoGap_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (m : ℕ) :
    _root_.AffinePolicies.TwoGap.d6 m = ORCore.ones m :=
  rfl
