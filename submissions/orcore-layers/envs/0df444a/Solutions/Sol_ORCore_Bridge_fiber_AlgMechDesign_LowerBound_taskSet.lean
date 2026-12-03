-- Prove2me | solution 1 for ORCore.Bridge.fiber.AlgMechDesign_LowerBound_taskSet

import Mathlib
import Definitions.Def_AlgMechDesign_LowerBound_Model
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem solution {n k : ℕ} (x : Fin k → Fin n) (i : Fin n) :
    _root_.AlgMechDesign.LowerBound.taskSet x i = ORCore.fiber x i :=
  rfl
