-- Prove2me | solution 1 for ORCore.Bridge.boolSign.PrescAnalytics_ERM_signOf

import Mathlib
import Definitions.Def_PrescAnalytics_ERM_Basic
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory Filter Topology

theorem solution (b : Bool) :
    _root_.PrescAnalytics.ERM.signOf b = ORCore.boolSign b :=
  rfl
