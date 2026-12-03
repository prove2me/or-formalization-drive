-- Prove2me | solution 1 for ORCore.Bridge.sumOn.LocalSearchFL_UFL_costF

import Mathlib
import Definitions.Def_LocalSearchFL_UFL_uflCost
import Definitions.Def_ORCore_L0_sumOn

theorem solution {Fa : Type} (f : Fa → ℝ) (S : Finset Fa) :
    _root_.LocalSearchFL.UFL.costF f S = ORCore.sumOn f S :=
  rfl
