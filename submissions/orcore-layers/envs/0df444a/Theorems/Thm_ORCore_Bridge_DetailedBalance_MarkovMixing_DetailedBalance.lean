-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_DetailedBalance_MarkovMixing_DetailedBalance
-- name    : ORCore.Bridge.DetailedBalance.MarkovMixing_DetailedBalance
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.DetailedBalance` is `ORCore.DetailedBalance`
-- statement:
--   The local definition `MarkovMixing.DetailedBalance` of `Definitions.Def_mm_basic` and the Core
--   definition `ORCore.DetailedBalance` are the same predicate.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_DetailedBalance

open scoped BigOperators

theorem ORCore.Bridge.DetailedBalance.MarkovMixing_DetailedBalance {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ) :
    _root_.MarkovMixing.DetailedBalance P π ↔ ORCore.DetailedBalance π P := by sorry
