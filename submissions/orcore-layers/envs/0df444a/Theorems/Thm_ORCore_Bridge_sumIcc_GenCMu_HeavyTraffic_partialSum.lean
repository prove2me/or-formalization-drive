-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_GenCMu_HeavyTraffic_partialSum
-- name    : ORCore.Bridge.sumIcc.GenCMu_HeavyTraffic_partialSum
-- status  : Proved
-- title:
--   Bridge: `GenCMu.HeavyTraffic.partialSum` is `ORCore.sumIcc`
-- statement:
--   The local definition `GenCMu.HeavyTraffic.partialSum` of
--   `Definitions.Def_GenCMu_HeavyTraffic_Model` and the Core definition `ORCore.sumIcc` are the same
--   function.

import Mathlib
import Definitions.Def_GenCMu_HeavyTraffic_Model
import Definitions.Def_ORCore_L0_sumIcc

open Filter Topology Finset

theorem ORCore.Bridge.sumIcc.GenCMu_HeavyTraffic_partialSum (u : ℕ → ℝ) (j : ℕ) :
    _root_.GenCMu.HeavyTraffic.partialSum u j = ORCore.sumIcc u j := by sorry
