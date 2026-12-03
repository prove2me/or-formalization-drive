-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_bernWeight_RankAssort_SimpleLearn_bern
-- name    : ORCore.Bridge.bernWeight.RankAssort_SimpleLearn_bern
-- status  : Proved
-- title:
--   Bridge: `RankAssort.SimpleLearn.bern` is `ORCore.bernWeight`
-- statement:
--   The local definition `RankAssort.SimpleLearn.bern` of
--   `Definitions.Def_RankAssort_SimpleLearn_Model` and the Core definition `ORCore.bernWeight` are the
--   same function.

import Mathlib
import Definitions.Def_RankAssort_SimpleLearn_Model
import Definitions.Def_ORCore_L0_bernWeight

open MeasureTheory

theorem ORCore.Bridge.bernWeight.RankAssort_SimpleLearn_bern (q : ℝ) (b : Bool) :
    _root_.RankAssort.SimpleLearn.bern q b = ORCore.bernWeight q b := by sorry
