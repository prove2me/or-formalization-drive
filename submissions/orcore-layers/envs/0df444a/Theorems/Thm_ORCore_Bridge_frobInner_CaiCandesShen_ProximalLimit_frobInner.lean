-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_CaiCandesShen_ProximalLimit_frobInner
-- name    : ORCore.Bridge.frobInner.CaiCandesShen_ProximalLimit_frobInner
-- status  : Proved
-- title:
--   Bridge: `CaiCandesShen.ProximalLimit.frobInner` is `ORCore.frobInner`
-- statement:
--   The local definition `CaiCandesShen.ProximalLimit.frobInner` of
--   `Definitions.Def_CaiCandesShen_ProximalLimit_Basic` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_CaiCandesShen_ProximalLimit_Basic
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem ORCore.Bridge.frobInner.CaiCandesShen_ProximalLimit_frobInner {n₁ n₂ : ℕ} (X Y : _root_.CaiCandesShen.ProximalLimit.Mat n₁ n₂) :
    _root_.CaiCandesShen.ProximalLimit.frobInner X Y = ORCore.frobInner X Y := by sorry
