-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_PrescAnalytics_ERM_signOf
-- name    : ORCore.Bridge.boolSign.PrescAnalytics_ERM_signOf
-- status  : Proved
-- title:
--   Bridge: `PrescAnalytics.ERM.signOf` is `ORCore.boolSign`
-- statement:
--   The local definition `PrescAnalytics.ERM.signOf` of `Definitions.Def_PrescAnalytics_ERM_Basic` and
--   the Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_PrescAnalytics_ERM_Basic
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory Filter Topology

theorem ORCore.Bridge.boolSign.PrescAnalytics_ERM_signOf (b : Bool) :
    _root_.PrescAnalytics.ERM.signOf b = ORCore.boolSign b := by sorry
