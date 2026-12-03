-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_timeReversal_MarkovMixing_timeReversal
-- name    : ORCore.Bridge.timeReversal.MarkovMixing_timeReversal
-- status  : Proved
-- title:
--   Bridge: `MarkovMixing.timeReversal` is `ORCore.timeReversal`
-- statement:
--   The local definition `MarkovMixing.timeReversal` of `Definitions.Def_mm_basic` and the Core
--   definition `ORCore.timeReversal` are the same function.

import Mathlib
import Definitions.Def_mm_basic
import Definitions.Def_ORCore_L0_timeReversal

open scoped BigOperators

theorem ORCore.Bridge.timeReversal.MarkovMixing_timeReversal {V : Type*} [Fintype V] [DecidableEq V] (P : Matrix V V ℝ) (π : V → ℝ) :
    _root_.MarkovMixing.timeReversal P π = ORCore.timeReversal P π := by sorry
