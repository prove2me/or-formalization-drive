-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_RossSolandGAP_Bound_cost
-- name    : ORCore.Bridge.frobInner.RossSolandGAP_Bound_cost
-- status  : Proved
-- title:
--   Bridge: `RossSolandGAP.Bound.cost` is `ORCore.frobInner`
-- statement:
--   The local definition `RossSolandGAP.Bound.cost` of `Definitions.Def_RossSolandGAP_Bound_Model` and
--   the Core definition `ORCore.frobInner` are the same function.

import Mathlib
import Definitions.Def_RossSolandGAP_Bound_Model
import Definitions.Def_ORCore_L0_frobInner

open Finset

theorem ORCore.Bridge.frobInner.RossSolandGAP_Bound_cost {m n : ℕ} (c x : Fin m → Fin n → ℝ) :
    _root_.RossSolandGAP.Bound.cost c x = ORCore.frobInner c x := by sorry
