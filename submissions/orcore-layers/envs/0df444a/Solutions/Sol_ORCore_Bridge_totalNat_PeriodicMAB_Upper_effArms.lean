-- Prove2me | solution 1 for ORCore.Bridge.totalNat.PeriodicMAB_Upper_effArms

import Mathlib
import Definitions.Def_PeriodicMAB_Upper_Model
import Definitions.Def_ORCore_L0_totalNat

open MeasureTheory ProbabilityTheory Finset
open scoped NNReal

theorem solution {K : ℕ} (Tper : Fin K → ℕ) :
    _root_.PeriodicMAB.Upper.effArms Tper = ORCore.totalNat Tper :=
  rfl
