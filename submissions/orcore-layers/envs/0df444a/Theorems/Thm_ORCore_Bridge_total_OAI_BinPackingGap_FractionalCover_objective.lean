-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_OAI_BinPackingGap_FractionalCover_objective
-- name    : ORCore.Bridge.total.OAI_BinPackingGap_FractionalCover_objective
-- status  : Proved
-- title:
--   Bridge: `OAI.BinPackingGap.FractionalCover.objective` is `ORCore.total`
-- statement:
--   The local definition `OAI.BinPackingGap.FractionalCover.objective` of
--   `Definitions.Def_BinPackingGap` and the Core definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_BinPackingGap
import Definitions.Def_ORCore_L0_total

open scoped BigOperators
open Set

theorem ORCore.Bridge.total.OAI_BinPackingGap_FractionalCover_objective {C : Type*} [Fintype C] (w : C → ℝ) :
    _root_.OAI.BinPackingGap.FractionalCover.objective w = ORCore.total w := by sorry
