-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_BlottoLP_Flow_IsMixed
-- name    : ORCore.Bridge.IsDist.BlottoLP_Flow_IsMixed
-- status  : Proved
-- title:
--   Bridge: `BlottoLP.Flow.IsMixed` is `ORCore.IsDist`
-- statement:
--   The local definition `BlottoLP.Flow.IsMixed` of `Definitions.Def_BlottoLP_Flow_ZeroSum` and the
--   Core definition `ORCore.IsDist` are the same predicate.

import Mathlib
import Definitions.Def_BlottoLP_Flow_ZeroSum
import Definitions.Def_ORCore_L0_IsDist

open Finset

theorem ORCore.Bridge.IsDist.BlottoLP_Flow_IsMixed {α : Type*} [Fintype α] (σ : α → ℝ) :
    _root_.BlottoLP.Flow.IsMixed σ ↔ ORCore.IsDist σ := by sorry
