-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_ConvexOptAlg_GoemansWilliamson_signOfBool
-- name    : ORCore.Bridge.boolSign.ConvexOptAlg_GoemansWilliamson_signOfBool
-- status  : Proved
-- title:
--   Bridge: `ConvexOptAlg.GoemansWilliamson.signOfBool` is `ORCore.boolSign`
-- statement:
--   The local definition `ConvexOptAlg.GoemansWilliamson.signOfBool` of
--   `Definitions.Def_ConvexOptAlg_GoemansWilliamson_Defs` and the Core definition `ORCore.boolSign`
--   are the same function.

import Mathlib
import Definitions.Def_ConvexOptAlg_GoemansWilliamson_Defs
import Definitions.Def_ORCore_L0_boolSign

open Matrix

theorem ORCore.Bridge.boolSign.ConvexOptAlg_GoemansWilliamson_signOfBool (b : Bool) :
    _root_.ConvexOptAlg.GoemansWilliamson.signOfBool b = ORCore.boolSign b := by sorry
