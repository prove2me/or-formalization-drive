-- Prove2me | solution 1 for ORCore.Bridge.totalNat.ContagionGrowth_FluidLimit_numHalfEdges

import Mathlib
import Definitions.Def_ContagionGrowth_FluidLimit_Network
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory ProbabilityTheory

theorem solution {n : ℕ} (deg : Fin n → ℕ) :
    _root_.ContagionGrowth.FluidLimit.numHalfEdges deg = ORCore.totalNat deg :=
  rfl
