-- Prove2me | solution 1 for ORCore.Bridge.ones.YeIPA_LP_ones

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.YeIPA.LP.ones n = ORCore.ones n :=
  rfl
