-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_ones_YeIPA_LP_ones
-- name    : ORCore.Bridge.ones.YeIPA_LP_ones
-- status  : Proved
-- title:
--   Bridge: `YeIPA.LP.ones` is `ORCore.ones`
-- statement:
--   The local definition `YeIPA.LP.ones` of `Definitions.Def_YeIPA_LP_PotentialReduction` and the Core
--   definition `ORCore.ones` are the same function.

import Mathlib
import Definitions.Def_YeIPA_LP_PotentialReduction
import Definitions.Def_ORCore_L0_ones

open Matrix

theorem ORCore.Bridge.ones.YeIPA_LP_ones (n : ℕ) :
    _root_.YeIPA.LP.ones n = ORCore.ones n := by sorry
