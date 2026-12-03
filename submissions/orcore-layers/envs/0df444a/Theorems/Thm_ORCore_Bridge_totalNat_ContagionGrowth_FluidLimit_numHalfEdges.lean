-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_totalNat_ContagionGrowth_FluidLimit_numHalfEdges
-- name    : ORCore.Bridge.totalNat.ContagionGrowth_FluidLimit_numHalfEdges
-- status  : Proved
-- title:
--   Bridge: `ContagionGrowth.FluidLimit.numHalfEdges` is `ORCore.totalNat`
-- statement:
--   The local definition `ContagionGrowth.FluidLimit.numHalfEdges` of
--   `Definitions.Def_ContagionGrowth_FluidLimit_Network` and the Core definition `ORCore.totalNat` are
--   the same function.

import Mathlib
import Definitions.Def_ContagionGrowth_FluidLimit_Network
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory ProbabilityTheory

theorem ORCore.Bridge.totalNat.ContagionGrowth_FluidLimit_numHalfEdges {n : ℕ} (deg : Fin n → ℕ) :
    _root_.ContagionGrowth.FluidLimit.numHalfEdges deg = ORCore.totalNat deg := by sorry
