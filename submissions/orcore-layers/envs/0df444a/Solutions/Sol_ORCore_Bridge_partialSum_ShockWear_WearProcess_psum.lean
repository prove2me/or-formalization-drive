-- Prove2me | solution 1 for ORCore.Bridge.partialSum.ShockWear_WearProcess_psum

import Mathlib
import Definitions.Def_ShockWear_WearProcess_Model
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory ProbabilityTheory
open scoped ENNReal NNReal

theorem solution {Ω : Type*} (X : ℕ → Ω → ℝ) (k : ℕ) (ω : Ω) :
    _root_.ShockWear.WearProcess.psum X k ω = ORCore.partialSum X k ω :=
  rfl
