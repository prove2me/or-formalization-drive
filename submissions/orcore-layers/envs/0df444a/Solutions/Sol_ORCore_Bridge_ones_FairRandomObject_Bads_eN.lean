-- Prove2me | solution 1 for ORCore.Bridge.ones.FairRandomObject_Bads_eN

import Mathlib
import Definitions.Def_FairRandomObject_Bads_Setting
import Definitions.Def_ORCore_L0_ones

open MeasureTheory

theorem solution (n : ℕ) :
    _root_.FairRandomObject.Bads.eN n = ORCore.ones n :=
  rfl
