-- Prove2me | solution 1 for ORCore.Bridge.frobSq.RegMCBSDE_Simulation_frobSq

import Mathlib
import Definitions.Def_RegMCBSDE_Simulation_Setting
import Definitions.Def_ORCore_L0_frobSq

open MeasureTheory ProbabilityTheory

theorem solution {m n : Type*} [Fintype m] [Fintype n] (A : Matrix m n ℝ) :
    _root_.RegMCBSDE.Simulation.frobSq A = ORCore.frobSq A :=
  rfl
