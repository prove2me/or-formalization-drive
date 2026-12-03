-- Prove2me | solution 1 for ORCore.Bridge.ones.KleinbergHITS_Conv_allOnes

import Mathlib
import Definitions.Def_KleinbergHITS_Conv_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem solution (n : ℕ) :
    _root_.KleinbergHITS.Conv.allOnes n = ORCore.ones n :=
  rfl
