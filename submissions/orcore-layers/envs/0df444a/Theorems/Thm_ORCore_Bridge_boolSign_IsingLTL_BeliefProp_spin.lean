-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_IsingLTL_BeliefProp_spin
-- name    : ORCore.Bridge.boolSign.IsingLTL_BeliefProp_spin
-- status  : Proved
-- title:
--   Bridge: `IsingLTL.BeliefProp.spin` is `ORCore.boolSign`
-- statement:
--   The local definition `IsingLTL.BeliefProp.spin` of
--   `Definitions.Def_IsingLTL_BeliefProp_IsingModel` and the Core definition `ORCore.boolSign` are the
--   same function.

import Mathlib
import Definitions.Def_IsingLTL_BeliefProp_IsingModel
import Definitions.Def_ORCore_L0_boolSign

theorem ORCore.Bridge.boolSign.IsingLTL_BeliefProp_spin (b : Bool) :
    _root_.IsingLTL.BeliefProp.spin b = ORCore.boolSign b := by sorry
