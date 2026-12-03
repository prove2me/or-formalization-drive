-- Prove2me | solution 1 for ORCore.Bridge.nullSigma.MFGLiquidation_Equilibrium_nullSigma

import Mathlib
import Definitions.Def_MFGLiquidation_Equilibrium_Setting
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem solution {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω) :
    _root_.MFGLiquidation.Equilibrium.nullSigma P = ORCore.nullSigma P :=
  rfl
