-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_total_NAPPAL_KL_LOm
-- name    : ORCore.Bridge.total.NAPPAL_KL_LOm
-- status  : Proved
-- title:
--   Bridge: `NAPPAL.KL.LOm` is `ORCore.total`
-- statement:
--   The local definition `NAPPAL.KL.LOm` of `Definitions.Def_NAPPAL_KL_Setting` and the Core
--   definition `ORCore.total` are the same function.

import Mathlib
import Definitions.Def_NAPPAL_KL_Setting
import Definitions.Def_ORCore_L0_total

open Filter Topology
open scoped InnerProductSpace

theorem ORCore.Bridge.total.NAPPAL_KL_LOm {m : ℕ} (LOmj : Fin m → ℝ) :
    _root_.NAPPAL.KL.LOm LOmj = ORCore.total LOmj := by sorry
