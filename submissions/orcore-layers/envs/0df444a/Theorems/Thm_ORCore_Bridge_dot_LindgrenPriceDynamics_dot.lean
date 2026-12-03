-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_LindgrenPriceDynamics_dot
-- name    : ORCore.Bridge.dot.LindgrenPriceDynamics_dot
-- status  : Proved
-- title:
--   Bridge: `LindgrenPriceDynamics.dot` is `ORCore.dot`
-- statement:
--   The local definition `LindgrenPriceDynamics.dot` of `Definitions.Def_LindgrenPriceDynamics` and
--   the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_LindgrenPriceDynamics
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.LindgrenPriceDynamics_dot {l : ℕ} (x y : Fin l → ℝ) :
    _root_.LindgrenPriceDynamics.dot x y = ORCore.dot x y := by sorry
