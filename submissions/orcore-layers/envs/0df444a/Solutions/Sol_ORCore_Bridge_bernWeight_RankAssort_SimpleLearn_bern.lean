-- Prove2me | solution 1 for ORCore.Bridge.bernWeight.RankAssort_SimpleLearn_bern

import Mathlib
import Definitions.Def_RankAssort_SimpleLearn_Model
import Definitions.Def_ORCore_L0_bernWeight

open MeasureTheory

theorem solution (q : ℝ) (b : Bool) :
    _root_.RankAssort.SimpleLearn.bern q b = ORCore.bernWeight q b :=
  rfl
