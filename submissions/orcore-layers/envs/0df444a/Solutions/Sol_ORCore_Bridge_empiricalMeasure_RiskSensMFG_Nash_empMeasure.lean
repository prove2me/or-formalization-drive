-- Prove2me | solution 1 for ORCore.Bridge.empiricalMeasure.RiskSensMFG_Nash_empMeasure

import Mathlib
import Definitions.Def_RiskSensMFG_Nash_Game
import Definitions.Def_ORCore_L0_empiricalMeasure

open MeasureTheory ProbabilityTheory Finset
open scoped ENNReal BoundedContinuousFunction

theorem solution {E : Type*} [MeasurableSpace E] {N : ℕ} (x : Fin N → E) :
    _root_.RiskSensMFG.Nash.empMeasure x = ORCore.empiricalMeasure x :=
  rfl
