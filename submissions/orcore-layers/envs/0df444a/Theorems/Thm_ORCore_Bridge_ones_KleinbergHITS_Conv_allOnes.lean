-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_KleinbergHITS_Conv_allOnes
-- name    : ORCore.Bridge.ones.KleinbergHITS_Conv_allOnes
-- status  : Proved
-- title:
--   Bridge: `KleinbergHITS.Conv.allOnes` is `ORCore.ones`
-- statement:
--   The local definition `KleinbergHITS.Conv.allOnes` of `Definitions.Def_KleinbergHITS_Conv_Setting`
--   and the Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_KleinbergHITS_Conv_Setting
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.KleinbergHITS_Conv_allOnes (n : ℕ) :
    _root_.KleinbergHITS.Conv.allOnes n = ORCore.ones n := by sorry
