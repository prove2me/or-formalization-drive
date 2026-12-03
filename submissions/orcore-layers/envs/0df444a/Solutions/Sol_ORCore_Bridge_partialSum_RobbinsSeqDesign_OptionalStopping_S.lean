-- Prove2me | solution 1 for ORCore.Bridge.partialSum.RobbinsSeqDesign_OptionalStopping_S

import Mathlib
import Definitions.Def_RobbinsSeqDesign_OptionalStopping_Setup
import Definitions.Def_ORCore_L0_partialSum

open MeasureTheory

theorem solution {Ω : Type*} (X : ℕ → Ω → ℝ) (n : ℕ) (ω : Ω) :
    _root_.RobbinsSeqDesign.OptionalStopping.S X n ω = ORCore.partialSum X n ω :=
  rfl
