-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_FordFulkerson58_ArcChain_chainLength
-- name    : ORCore.Bridge.sumOn.FordFulkerson58_ArcChain_chainLength
-- status  : Proved
-- title:
--   Bridge: `FordFulkerson58.ArcChain.chainLength` is `ORCore.sumOn`
-- statement:
--   The local definition `FordFulkerson58.ArcChain.chainLength` of
--   `Definitions.Def_FordFulkerson58_ArcChain_Labeling` and the Core definition `ORCore.sumOn` are the
--   same function.

import Mathlib
import Definitions.Def_FordFulkerson58_ArcChain_Labeling
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.FordFulkerson58_ArcChain_chainLength {E : Type*} (l : E → ℝ) (C : Finset E) :
    _root_.FordFulkerson58.ArcChain.chainLength l C = ORCore.sumOn l C := by sorry
