-- Prove2me | solution 1 for ORCore.Bridge.boolSign.BartlettNN_Margin_pm

import Mathlib
import Definitions.Def_BartlettNN_Margin_Classification
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem solution (b : Bool) :
    _root_.BartlettNN.Margin.pm b = ORCore.boolSign b :=
  rfl
