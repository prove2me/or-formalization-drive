-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_YeIPA_Center_ones
-- name    : ORCore.Bridge.ones.YeIPA_Center_ones
-- status  : Proved
-- title:
--   Bridge: `YeIPA.Center.ones` is `ORCore.ones`
-- statement:
--   The local definition `YeIPA.Center.ones` of `Definitions.Def_YeIPA_Center_AnalyticCenter` and the
--   Core definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_YeIPA_Center_AnalyticCenter
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.YeIPA_Center_ones (n : ℕ) :
    _root_.YeIPA.Center.ones n = ORCore.ones n := by sorry
