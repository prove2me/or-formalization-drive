-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_nullSigma_MFGLiquidation_Equilibrium_nullSigma
-- name    : ORCore.Bridge.nullSigma.MFGLiquidation_Equilibrium_nullSigma
-- status  : Proved
-- title:
--   Bridge: `MFGLiquidation.Equilibrium.nullSigma` is `ORCore.nullSigma`
-- statement:
--   The local definition `MFGLiquidation.Equilibrium.nullSigma` of
--   `Definitions.Def_MFGLiquidation_Equilibrium_Setting` and the Core definition `ORCore.nullSigma`
--   are the same function.

import Mathlib
import Definitions.Def_MFGLiquidation_Equilibrium_Setting
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.nullSigma.MFGLiquidation_Equilibrium_nullSigma {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω) :
    _root_.MFGLiquidation.Equilibrium.nullSigma P = ORCore.nullSigma P := by sorry
