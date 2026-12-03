-- Prove2me | solution 1 for ORCore.Bridge.boolSign.ConvexOptAlg_GoemansWilliamson_signOfBool

import Mathlib
import Definitions.Def_ConvexOptAlg_GoemansWilliamson_Defs
import Definitions.Def_ORCore_L0_boolSign

open Matrix

theorem solution (b : Bool) :
    _root_.ConvexOptAlg.GoemansWilliamson.signOfBool b = ORCore.boolSign b :=
  rfl
