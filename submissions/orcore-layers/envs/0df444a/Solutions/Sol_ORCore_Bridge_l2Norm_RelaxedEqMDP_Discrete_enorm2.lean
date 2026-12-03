-- Prove2me | solution 1 for ORCore.Bridge.l2Norm.RelaxedEqMDP_Discrete_enorm2

import Mathlib
import Definitions.Def_RelaxedEqMDP_Discrete_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory Filter Topology Matrix

theorem solution {d : ℕ} (y : Fin d → ℝ) :
    _root_.RelaxedEqMDP.Discrete.enorm2 y = ORCore.l2Norm y :=
  rfl
