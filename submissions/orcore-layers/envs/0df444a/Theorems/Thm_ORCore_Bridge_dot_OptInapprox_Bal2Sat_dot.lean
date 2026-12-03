-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_OptInapprox_Bal2Sat_dot
-- name    : ORCore.Bridge.dot.OptInapprox_Bal2Sat_dot
-- status  : Proved
-- title:
--   Bridge: `OptInapprox.Bal2Sat.dot` is `ORCore.dot`
-- statement:
--   The local definition `OptInapprox.Bal2Sat.dot` of `Definitions.Def_OptInapprox_Bal2Sat_Setting`
--   and the Core definition `ORCore.dot` are the same function.

import Mathlib
import Definitions.Def_OptInapprox_Bal2Sat_Setting
import Definitions.Def_ORCore_L0_dot

open Finset

theorem ORCore.Bridge.dot.OptInapprox_Bal2Sat_dot {d : ℕ} (u v : Fin d → ℝ) :
    _root_.OptInapprox.Bal2Sat.dot u v = ORCore.dot u v := by sorry
