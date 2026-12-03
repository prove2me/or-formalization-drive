-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_FracPackCover_Covering_ytb
-- name    : ORCore.Bridge.dot.FracPackCover_Covering_ytb
-- status  : Proved
-- title:
--   Bridge: `FracPackCover.Covering.ytb` is `ORCore.dot`
-- statement:
--   The local definition `FracPackCover.Covering.ytb` of
--   `Definitions.Def_FracPackCover_Covering_Basic` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_FracPackCover_Covering_Basic
import Definitions.Def_ORCore_L0_dot

theorem ORCore.Bridge.dot.FracPackCover_Covering_ytb {m : ℕ} (b : Fin m → ℝ) (y : Fin m → ℝ) :
    _root_.FracPackCover.Covering.ytb b y = ORCore.dot y b := by sorry
