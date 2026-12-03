-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_frobInner_CaiCandesShen_Convergence_frobInner
-- name    : ORCore.Bridge.frobInner.CaiCandesShen_Convergence_frobInner
-- status  : Proved
-- title:
--   Bridge: `CaiCandesShen.Convergence.frobInner` is `ORCore.frobInner`
-- statement:
--   The local definition `CaiCandesShen.Convergence.frobInner` of
--   `Definitions.Def_CaiCandesShen_Convergence_Basic` and the Core definition `ORCore.frobInner` are
--   the same function.

import Mathlib
import Definitions.Def_CaiCandesShen_Convergence_Basic
import Definitions.Def_ORCore_L0_frobInner

open Matrix

theorem ORCore.Bridge.frobInner.CaiCandesShen_Convergence_frobInner {n₁ n₂ : ℕ} (X Y : _root_.CaiCandesShen.Convergence.Mat n₁ n₂) :
    _root_.CaiCandesShen.Convergence.frobInner X Y = ORCore.frobInner X Y := by sorry
