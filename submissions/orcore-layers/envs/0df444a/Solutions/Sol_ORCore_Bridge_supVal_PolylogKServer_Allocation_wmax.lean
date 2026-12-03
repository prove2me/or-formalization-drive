-- Prove2me | solution 1 for ORCore.Bridge.supVal.PolylogKServer_Allocation_wmax

import Mathlib
import Definitions.Def_PolylogKServer_Allocation_Problem
import Definitions.Def_ORCore_L0_supVal

open Finset

theorem solution {d : ℕ} (w : Fin d → ℝ) :
    _root_.PolylogKServer.Allocation.wmax w = ORCore.supVal w :=
  rfl
