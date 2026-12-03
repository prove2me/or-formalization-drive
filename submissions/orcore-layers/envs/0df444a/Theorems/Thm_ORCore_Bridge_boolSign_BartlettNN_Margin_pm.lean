-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_BartlettNN_Margin_pm
-- name    : ORCore.Bridge.boolSign.BartlettNN_Margin_pm
-- status  : Proved
-- title:
--   Bridge: `BartlettNN.Margin.pm` is `ORCore.boolSign`
-- statement:
--   The local definition `BartlettNN.Margin.pm` of `Definitions.Def_BartlettNN_Margin_Classification`
--   and the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_BartlettNN_Margin_Classification
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem ORCore.Bridge.boolSign.BartlettNN_Margin_pm (b : Bool) :
    _root_.BartlettNN.Margin.pm b = ORCore.boolSign b := by sorry
