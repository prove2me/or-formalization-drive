-- Prove2me | solution 1 for ORCore.Bridge.partialSum.SmithRenewal_Elementary_S

import Mathlib
import Definitions.Def_SmithRenewal_Elementary_RenewalProcess
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal

theorem solution {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.SmithRenewal.Elementary.S X n ω = ORCore.partialSum X n ω :=
  rfl
