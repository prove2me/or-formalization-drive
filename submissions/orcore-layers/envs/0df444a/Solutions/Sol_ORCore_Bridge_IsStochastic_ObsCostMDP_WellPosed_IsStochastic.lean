-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.ObsCostMDP_WellPosed_IsStochastic

import Mathlib
import Definitions.Def_ObsCostMDP_WellPosed_OCM
import Definitions.Def_ORCore_L0_IsStochastic

theorem solution {X : Type*} [Fintype X] (P : Matrix X X ℝ) :
    _root_.ObsCostMDP.WellPosed.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
