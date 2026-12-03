-- Prove2me | solution 1 for ORCore.Bridge.nullSigma.ClosedLoopMFG_Limit_nullSigma

import Mathlib
import Definitions.Def_ClosedLoopMFG_Limit_Model
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω) :
    _root_.ClosedLoopMFG.Limit.nullSigma P = ORCore.nullSigma P :=
  rfl
