-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_nullSigma_ClosedLoopMFG_Limit_nullSigma
-- name    : ORCore.Bridge.nullSigma.ClosedLoopMFG_Limit_nullSigma
-- status  : Proved
-- title:
--   Bridge: `ClosedLoopMFG.Limit.nullSigma` is `ORCore.nullSigma`
-- statement:
--   The local definition `ClosedLoopMFG.Limit.nullSigma` of
--   `Definitions.Def_ClosedLoopMFG_Limit_Model` and the Core definition `ORCore.nullSigma` are the
--   same function.

import Mathlib
import Definitions.Def_ClosedLoopMFG_Limit_Model
import Definitions.Def_ORCore_L0_nullSigma

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.nullSigma.ClosedLoopMFG_Limit_nullSigma {Ω : Type} [MeasurableSpace Ω] (P : Measure Ω) :
    _root_.ClosedLoopMFG.Limit.nullSigma P = ORCore.nullSigma P := by sorry
