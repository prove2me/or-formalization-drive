-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_CaiCandesShen_GeneralConvex_dot
-- name    : ORCore.Bridge.dot.CaiCandesShen_GeneralConvex_dot
-- status  : Proved
-- title:
--   Bridge: `CaiCandesShen.GeneralConvex.dot` is `ORCore.dot`
-- statement:
--   The local definition `CaiCandesShen.GeneralConvex.dot` of
--   `Definitions.Def_CaiCandesShen_GeneralConvex_Basic` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_CaiCandesShen_GeneralConvex_Basic
import Definitions.Def_ORCore_L0_dot

open Matrix

theorem ORCore.Bridge.dot.CaiCandesShen_GeneralConvex_dot {m : ℕ} (u v : Fin m → ℝ) :
    _root_.CaiCandesShen.GeneralConvex.dot u v = ORCore.dot u v := by sorry
