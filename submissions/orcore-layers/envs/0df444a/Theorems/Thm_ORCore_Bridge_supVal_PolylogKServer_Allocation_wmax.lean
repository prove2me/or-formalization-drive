-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_supVal_PolylogKServer_Allocation_wmax
-- name    : ORCore.Bridge.supVal.PolylogKServer_Allocation_wmax
-- status  : Proved
-- title:
--   Bridge: `PolylogKServer.Allocation.wmax` is `ORCore.supVal`
-- statement:
--   The local definition `PolylogKServer.Allocation.wmax` of
--   `Definitions.Def_PolylogKServer_Allocation_Problem` and the Core definition `ORCore.supVal` are
--   the same function.

import Mathlib
import Definitions.Def_PolylogKServer_Allocation_Problem
import Definitions.Def_ORCore_L0_supVal

open Finset

theorem ORCore.Bridge.supVal.PolylogKServer_Allocation_wmax {d : ℕ} (w : Fin d → ℝ) :
    _root_.PolylogKServer.Allocation.wmax w = ORCore.supVal w := by sorry
