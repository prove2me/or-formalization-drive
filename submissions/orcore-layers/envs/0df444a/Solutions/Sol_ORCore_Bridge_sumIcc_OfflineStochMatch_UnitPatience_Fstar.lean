-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.OfflineStochMatch_UnitPatience_Fstar

import Mathlib
import Definitions.Def_OfflineStochMatch_UnitPatience_Setting
import Definitions.Def_ORCore_L0_sumIcc

open Finset

theorem solution (z : ℕ → ℝ) (i : ℕ) :
    _root_.OfflineStochMatch.UnitPatience.Fstar z i = ORCore.sumIcc z i :=
  rfl
