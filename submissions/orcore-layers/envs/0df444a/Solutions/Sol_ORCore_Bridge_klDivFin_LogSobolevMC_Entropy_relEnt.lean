-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.LogSobolevMC_Entropy_relEnt

import Mathlib
import Definitions.Def_LogSobolevMC_Entropy_Setting
import Definitions.Def_ORCore_L0_klDivFin

open scoped BigOperators

theorem solution {V : Type*} [Fintype V] (π μ : V → ℝ) :
    _root_.LogSobolevMC.Entropy.relEnt π μ = ORCore.klDivFin μ π :=
  rfl
