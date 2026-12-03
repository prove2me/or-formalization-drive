-- Prove2me | solution 1 for ORCore.Bridge.IsDist.TPG_IsProbVec

import Mathlib
import Definitions.Def_TPG_Model
import Definitions.Def_ORCore_L0_IsDist

open MeasureTheory ProbabilityTheory
open scoped BigOperators ENNReal

theorem solution {S : Type} [Fintype S] (f : S → ℝ) :
    _root_.TPG.IsProbVec f ↔ ORCore.IsDist f :=
  Iff.rfl
