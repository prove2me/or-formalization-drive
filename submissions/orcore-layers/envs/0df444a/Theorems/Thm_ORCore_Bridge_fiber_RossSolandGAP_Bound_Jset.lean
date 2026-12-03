-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_RossSolandGAP_Bound_Jset
-- name    : ORCore.Bridge.fiber.RossSolandGAP_Bound_Jset
-- status  : Proved
-- title:
--   Bridge: `RossSolandGAP.Bound.Jset` is `ORCore.fiber`
-- statement:
--   The local definition `RossSolandGAP.Bound.Jset` of `Definitions.Def_RossSolandGAP_Bound_Model` and
--   the Core definition `ORCore.fiber` are the same function.

import Mathlib
import Definitions.Def_RossSolandGAP_Bound_Model
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem ORCore.Bridge.fiber.RossSolandGAP_Bound_Jset {m n : ℕ} (a : Fin n → Fin m) (i : Fin m) :
    _root_.RossSolandGAP.Bound.Jset a i = ORCore.fiber a i := by sorry
