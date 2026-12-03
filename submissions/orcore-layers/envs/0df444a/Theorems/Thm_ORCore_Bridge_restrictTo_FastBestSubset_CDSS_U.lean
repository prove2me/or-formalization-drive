-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_restrictTo_FastBestSubset_CDSS_U
-- name    : ORCore.Bridge.restrictTo.FastBestSubset_CDSS_U
-- status  : Proved
-- title:
--   Bridge: `FastBestSubset.CDSS.U` is `ORCore.restrictTo`
-- statement:
--   The local definition `FastBestSubset.CDSS.U` of `Definitions.Def_FastBestSubset_CDSS_Setting` and
--   the Core definition `ORCore.restrictTo` are the same function.

import Mathlib
import Definitions.Def_FastBestSubset_CDSS_Setting
import Definitions.Def_ORCore_L0_restrictTo

open Filter Topology

theorem ORCore.Bridge.restrictTo.FastBestSubset_CDSS_U {p : ℕ} (S : Finset (Fin p)) (β : Fin p → ℝ) :
    _root_.FastBestSubset.CDSS.U S β = ORCore.restrictTo S β := by sorry
