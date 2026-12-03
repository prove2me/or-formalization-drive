-- Prove2me | solution 1 for ORCore.Bridge.nullSigma.ReflectedBSDE_Existence_nullSigma

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem solution {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω) :
    _root_.ReflectedBSDE.Existence.nullSigma P = ORCore.nullSigma P :=
  rfl
