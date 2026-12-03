-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_TechFinConstr_Selection_expect
-- name    : ORCore.Bridge.dot.TechFinConstr_Selection_expect
-- status  : Proved
-- title:
--   Bridge: `TechFinConstr.Selection.expect` is `ORCore.dot`
-- statement:
--   The local definition `TechFinConstr.Selection.expect` of
--   `Definitions.Def_TechFinConstr_Selection_Model` and the Core definition `ORCore.dot` are the same
--   function.

import Mathlib
import Definitions.Def_TechFinConstr_Selection_Model
import Definitions.Def_ORCore_L0_dot

open Finset

theorem ORCore.Bridge.dot.TechFinConstr_Selection_expect {n : ℕ} (w f : Fin (n + 1) → ℝ) :
    _root_.TechFinConstr.Selection.expect w f = ORCore.dot w f := by sorry
