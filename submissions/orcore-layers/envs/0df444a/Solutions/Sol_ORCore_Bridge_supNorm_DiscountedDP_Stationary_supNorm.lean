-- Prove2me | solution 1 for ORCore.Bridge.supNorm.DiscountedDP_Stationary_supNorm

import Mathlib
import Definitions.Def_DiscountedDP_Stationary_Operators
import Definitions.Def_ORCore_L0_supNorm

open MeasureTheory ProbabilityTheory

theorem solution {S : Type*} [MeasurableSpace S] [StandardBorelSpace S] [Nonempty S] (u : S → ℝ) :
    _root_.DiscountedDP.Stationary.supNorm u = ORCore.supNorm u :=
  rfl
