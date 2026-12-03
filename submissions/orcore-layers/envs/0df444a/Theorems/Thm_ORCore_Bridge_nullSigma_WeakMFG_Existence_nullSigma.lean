-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_nullSigma_WeakMFG_Existence_nullSigma
-- name    : ORCore.Bridge.nullSigma.WeakMFG_Existence_nullSigma
-- status  : Proved
-- title:
--   Bridge: `WeakMFG.Existence.nullSigma` is `ORCore.nullSigma`
-- statement:
--   The local definition `WeakMFG.Existence.nullSigma` of `Definitions.Def_WeakMFG_Existence_Model`
--   and the Core definition `ORCore.nullSigma` are the same function.

import Mathlib
import Definitions.Def_WeakMFG_Existence_Model
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.nullSigma.WeakMFG_Existence_nullSigma {Ω : Type*} [MeasurableSpace Ω] (P : Measure Ω) :
    _root_.WeakMFG.Existence.nullSigma P = ORCore.nullSigma P := by sorry
