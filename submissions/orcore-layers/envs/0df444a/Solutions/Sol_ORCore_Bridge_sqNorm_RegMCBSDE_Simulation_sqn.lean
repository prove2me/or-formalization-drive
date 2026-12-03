-- Prove2me | solution 1 for ORCore.Bridge.sqNorm.RegMCBSDE_Simulation_sqn

import Mathlib
import Definitions.Def_RegMCBSDE_Simulation_Setting
import Definitions.Def_ORCore_L0_sqNorm

open MeasureTheory ProbabilityTheory

theorem solution {ι : Type*} [Fintype ι] (x : ι → ℝ) :
    _root_.RegMCBSDE.Simulation.sqn x = ORCore.sqNorm x :=
  rfl
