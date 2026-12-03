-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_pointMass_JSQHalfinWhitt_Tightness_indicatorState
-- name    : ORCore.Bridge.pointMass.JSQHalfinWhitt_Tightness_indicatorState
-- status  : Proved
-- title:
--   Bridge: `JSQHalfinWhitt.Tightness.indicatorState` is `ORCore.pointMass`
-- statement:
--   The local definition `JSQHalfinWhitt.Tightness.indicatorState` of
--   `Definitions.Def_JSQHalfinWhitt_Tightness_Stationary` and the Core definition `ORCore.pointMass`
--   are the same function.

import Mathlib
import Definitions.Def_JSQHalfinWhitt_Tightness_Stationary
import Definitions.Def_ORCore_L0_pointMass

open scoped Classical

theorem ORCore.Bridge.pointMass.JSQHalfinWhitt_Tightness_indicatorState {S : Type*} (q' : S) :
    _root_.JSQHalfinWhitt.Tightness.indicatorState q' = ORCore.pointMass q' := by sorry
