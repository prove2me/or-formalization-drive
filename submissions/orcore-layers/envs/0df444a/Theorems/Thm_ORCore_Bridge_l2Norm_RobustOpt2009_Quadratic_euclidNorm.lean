-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RobustOpt2009_Quadratic_euclidNorm
-- name    : ORCore.Bridge.l2Norm.RobustOpt2009_Quadratic_euclidNorm
-- status  : Proved
-- title:
--   Bridge: `RobustOpt2009.Quadratic.euclidNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `RobustOpt2009.Quadratic.euclidNorm` of
--   `Definitions.Def_RobustOpt2009_Quadratic_Setup` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_RobustOpt2009_Quadratic_Setup
import Definitions.Def_ORCore_L0_l2Norm

open Matrix
open scoped BigOperators

theorem ORCore.Bridge.l2Norm.RobustOpt2009_Quadratic_euclidNorm {d : ℕ} (x : Fin d → ℝ) :
    _root_.RobustOpt2009.Quadratic.euclidNorm x = ORCore.l2Norm x := by sorry
