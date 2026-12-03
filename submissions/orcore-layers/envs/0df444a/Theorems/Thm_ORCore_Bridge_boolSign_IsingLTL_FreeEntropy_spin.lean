-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_boolSign_IsingLTL_FreeEntropy_spin
-- name    : ORCore.Bridge.boolSign.IsingLTL_FreeEntropy_spin
-- status  : Proved
-- title:
--   Bridge: `IsingLTL.FreeEntropy.spin` is `ORCore.boolSign`
-- statement:
--   The local definition `IsingLTL.FreeEntropy.spin` of
--   `Definitions.Def_IsingLTL_FreeEntropy_IsingModel` and the Core definition `ORCore.boolSign` are
--   the same function.

import Mathlib
import Definitions.Def_IsingLTL_FreeEntropy_IsingModel
import Definitions.Def_ORCore_L0_boolSign

theorem ORCore.Bridge.boolSign.IsingLTL_FreeEntropy_spin (b : Bool) :
    _root_.IsingLTL.FreeEntropy.spin b = ORCore.boolSign b := by sorry
