-- Prove2me | solution 1 for ORCore.Bridge.maxVal.StableDispatch_Markov_muMax

import Mathlib
import Definitions.Def_StableDispatch_Markov_Setting
import Definitions.Def_ORCore_L0_maxVal

theorem solution {n : ℕ} [NeZero n] (μ : Fin n → ℝ) :
    _root_.StableDispatch.Markov.muMax μ = ORCore.maxVal μ :=
  rfl
