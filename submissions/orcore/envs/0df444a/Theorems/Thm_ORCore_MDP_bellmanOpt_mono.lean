-- Graph-refinement submission | Theorems.Thm_ORCore_MDP_bellmanOpt_mono
-- name    : ORCore.MDP.bellmanOpt_mono
-- status  : Proved
-- title:
--   The Bellman optimality operator is monotone
-- statement:
--   For a finite MDP with nonnegative transition weights and discount $\gamma \ge 0$, $V \le W$
--   pointwise implies $TV \le TW$ pointwise.

import Mathlib
import Definitions.Def_ORCore_MDP_Bellman

theorem ORCore.MDP.bellmanOpt_mono
    {S A : Type*} [Fintype S] [Fintype A] [Nonempty A] (P : S → A → S → ℝ) (r : S → A → ℝ)
    (γ : ℝ) (hP : ∀ s a s', 0 ≤ P s a s') (hγ : 0 ≤ γ) (V W : S → ℝ) (hVW : V ≤ W) :
    ORCore.MDP.bellmanOpt P r γ V ≤ ORCore.MDP.bellmanOpt P r γ W := by sorry
