-- Prove2me | solution 1 for ORCore.Bridge.pointMass.JSQHalfinWhitt_Tightness_indicatorState

import Mathlib
import Definitions.Def_JSQHalfinWhitt_Tightness_Stationary
import Definitions.Def_ORCore_L0_pointMass

open scoped Classical

theorem solution {S : Type*} (q' : S) :
    _root_.JSQHalfinWhitt.Tightness.indicatorState q' = ORCore.pointMass q' :=
  rfl
