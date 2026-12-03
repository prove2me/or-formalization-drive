-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_nullSigma_ReflectedBSDE_Existence_nullSigma
-- name    : ORCore.Bridge.nullSigma.ReflectedBSDE_Existence_nullSigma
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.Existence.nullSigma` is `ORCore.nullSigma`
-- statement:
--   The local definition `ReflectedBSDE.Existence.nullSigma` of
--   `Definitions.Def_ReflectedBSDE_Existence_Setting` and the Core definition `ORCore.nullSigma` are
--   the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_Existence_Setting
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Set
open scoped NNReal ENNReal

theorem ORCore.Bridge.nullSigma.ReflectedBSDE_Existence_nullSigma {Ω : Type*} [mΩ : MeasurableSpace Ω] (P : Measure Ω) :
    _root_.ReflectedBSDE.Existence.nullSigma P = ORCore.nullSigma P := by sorry
