-- Prove2me | solution 1 for ORCore.Bridge.fiber.AlgMechDesign_Additive_taskSet

import Mathlib
import Definitions.Def_AlgMechDesign_Additive_Model
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem solution {n k : ℕ} (x : Fin k → Fin n) (i : Fin n) :
    _root_.AlgMechDesign.Additive.taskSet x i = ORCore.fiber x i :=
  rfl
