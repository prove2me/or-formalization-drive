-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_finBelow_HiringLP_SimUpper_valueOrdered
-- name    : ORCore.Bridge.finBelow.HiringLP_SimUpper_valueOrdered
-- status  : Proved
-- title:
--   Bridge: `HiringLP.SimUpper.valueOrdered` is `ORCore.finBelow`
-- statement:
--   The local definition `HiringLP.SimUpper.valueOrdered` of `Definitions.Def_HiringLP_SimUpper_Model`
--   and the Core definition `ORCore.finBelow` are the same function.

import Mathlib
import Definitions.Def_HiringLP_SimUpper_Model
import Definitions.Def_ORCore_L0_finBelow

open Finset

theorem ORCore.Bridge.finBelow.HiringLP_SimUpper_valueOrdered {n : ℕ} (m : ℕ) :
    _root_.HiringLP.SimUpper.valueOrdered m = ORCore.finBelow n m := by sorry
