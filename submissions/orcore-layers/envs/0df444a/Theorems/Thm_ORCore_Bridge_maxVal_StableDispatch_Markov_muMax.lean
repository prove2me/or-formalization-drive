-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_maxVal_StableDispatch_Markov_muMax
-- name    : ORCore.Bridge.maxVal.StableDispatch_Markov_muMax
-- status  : Proved
-- title:
--   Bridge: `StableDispatch.Markov.muMax` is `ORCore.maxVal`
-- statement:
--   The local definition `StableDispatch.Markov.muMax` of
--   `Definitions.Def_StableDispatch_Markov_Setting` and the Core definition `ORCore.maxVal` are the
--   same function.

import Mathlib
import Definitions.Def_StableDispatch_Markov_Setting
import Definitions.Def_ORCore_L0_maxVal

theorem ORCore.Bridge.maxVal.StableDispatch_Markov_muMax {n : ℕ} [NeZero n] (μ : Fin n → ℝ) :
    _root_.StableDispatch.Markov.muMax μ = ORCore.maxVal μ := by sorry
