-- Prove2me | solution 1 for ORCore.Bridge.ones.YeIPA_Center_ones

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.YeIPA.Center.ones n = ORCore.ones n :=
  rfl
