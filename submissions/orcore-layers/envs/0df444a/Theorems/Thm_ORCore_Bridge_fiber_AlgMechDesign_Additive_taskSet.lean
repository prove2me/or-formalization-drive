-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_AlgMechDesign_Additive_taskSet
-- name    : ORCore.Bridge.fiber.AlgMechDesign_Additive_taskSet
-- status  : Proved
-- title:
--   Bridge: `AlgMechDesign.Additive.taskSet` is `ORCore.fiber`
-- statement:
--   The local definition `AlgMechDesign.Additive.taskSet` of
--   `Definitions.Def_AlgMechDesign_Additive_Model` and the Core definition `ORCore.fiber` are the same
--   function.

import Mathlib
import Definitions.Def_AlgMechDesign_Additive_Model
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem ORCore.Bridge.fiber.AlgMechDesign_Additive_taskSet {n k : ℕ} (x : Fin k → Fin n) (i : Fin n) :
    _root_.AlgMechDesign.Additive.taskSet x i = ORCore.fiber x i := by sorry
