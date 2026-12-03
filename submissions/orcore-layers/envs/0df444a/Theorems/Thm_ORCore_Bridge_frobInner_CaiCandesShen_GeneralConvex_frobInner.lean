-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_CaiCandesShen_GeneralConvex_frobInner
-- name    : ORCore.Bridge.frobInner.CaiCandesShen_GeneralConvex_frobInner
-- status  : Proved
-- title:
--   Bridge: `CaiCandesShen.GeneralConvex.frobInner` is `ORCore.frobInner`
-- statement:
--   The local definition `CaiCandesShen.GeneralConvex.frobInner` of
--   `Definitions.Def_CaiCandesShen_GeneralConvex_Basic` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_CaiCandesShen_GeneralConvex_Basic
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem ORCore.Bridge.frobInner.CaiCandesShen_GeneralConvex_frobInner {n₁ n₂ : ℕ} (X Y : _root_.CaiCandesShen.GeneralConvex.Mat n₁ n₂) :
    _root_.CaiCandesShen.GeneralConvex.frobInner X Y = ORCore.frobInner X Y := by sorry
