-- Prove2me | solution 1 for ORCore.Bridge.partialSum.SolomonRWRE_Recurrence_partialSum

import Mathlib
import Definitions.Def_SolomonRWRE_Recurrence_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory Filter
open scoped ENNReal

theorem solution {Ω : Type*} (Y : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SolomonRWRE.Recurrence.partialSum Y n ω = ORCore.partialSum Y n ω :=
  rfl
