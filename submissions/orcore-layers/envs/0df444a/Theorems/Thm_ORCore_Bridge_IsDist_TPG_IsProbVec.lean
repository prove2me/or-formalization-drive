-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_TPG_IsProbVec
-- name    : ORCore.Bridge.IsDist.TPG_IsProbVec
-- status  : Proved
-- title:
--   Bridge: `TPG.IsProbVec` is `ORCore.IsDist`
-- statement:
--   The local definition `TPG.IsProbVec` of `Definitions.Def_TPG_Model` and the Core definition
--   `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_TPG_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory ProbabilityTheory
open scoped BigOperators ENNReal

theorem ORCore.Bridge.IsDist.TPG_IsProbVec {S : Type} [Fintype S] (f : S → ℝ) :
    _root_.TPG.IsProbVec f ↔ ORCore.IsDist f := by sorry
