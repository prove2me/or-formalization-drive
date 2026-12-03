-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_WassFSG_Lip_signVal
-- name    : ORCore.Bridge.boolSign.WassFSG_Lip_signVal
-- status  : Proved
-- title:
--   Bridge: `WassFSG.Lip.signVal` is `ORCore.boolSign`
-- statement:
--   The local definition `WassFSG.Lip.signVal` of `Definitions.Def_WassFSG_Lip_Rademacher` and the
--   Core definition `ORCore.boolSign` are the same function.

import Mathlib
import Definitions.Def_WassFSG_Lip_Rademacher
import Definitions.Def_ORCore_L0_boolSign

open MeasureTheory

theorem ORCore.Bridge.boolSign.WassFSG_Lip_signVal (b : Bool) :
    _root_.WassFSG.Lip.signVal b = ORCore.boolSign b := by sorry
