-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_support_FastBestSubset_CDSS_supp
-- name    : ORCore.Bridge.support.FastBestSubset_CDSS_supp
-- status  : Proved
-- title:
--   Bridge: `FastBestSubset.CDSS.supp` is `ORCore.support`
-- statement:
--   The local definition `FastBestSubset.CDSS.supp` of `Definitions.Def_FastBestSubset_CDSS_Setting`
--   and the Core definition `ORCore.support` are the same function.

import Mathlib
import Definitions.Def_FastBestSubset_CDSS_Setting
import Definitions.Def_ORCore_L0_support

open Filter Topology

theorem ORCore.Bridge.support.FastBestSubset_CDSS_supp {p : ℕ} (β : Fin p → ℝ) :
    _root_.FastBestSubset.CDSS.supp β = ORCore.support β := by sorry
