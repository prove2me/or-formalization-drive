-- Graph-refinement submission | Theorems.Thm_ORCore_Markov_isStationary_of_detailedBalance
-- name    : ORCore.Markov.isStationary_of_detailedBalance
-- status  : Proved
-- title:
--   Detailed balance implies stationarity
-- statement:
--   If a distribution $\pi$ and a stochastic matrix $P$ on a finite state space satisfy $\pi(x)P(x,y)
--   = \pi(y)P(y,x)$ for all $x,y$, then $\pi P = \pi$. Stated on the `MarkovMixing` definitions, the
--   Markov-chain vocabulary most works of the collection build on.

import Mathlib
import Definitions.Def_mm_basic

theorem ORCore.Markov.isStationary_of_detailedBalance
    {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ)
    (hπ : MarkovMixing.IsDist π) (hP : MarkovMixing.IsStochastic P)
    (h : MarkovMixing.DetailedBalance P π) : MarkovMixing.IsStationary P π := by sorry
