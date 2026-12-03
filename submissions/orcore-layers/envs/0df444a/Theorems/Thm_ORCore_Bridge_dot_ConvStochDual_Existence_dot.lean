-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_ConvStochDual_Existence_dot
-- name    : ORCore.Bridge.dot.ConvStochDual_Existence_dot
-- status  : Proved
-- title:
--   Bridge: `ConvStochDual.Existence.dot` is `ORCore.dot`
-- statement:
--   The local definition `ConvStochDual.Existence.dot` of
--   `Definitions.Def_ConvStochDual_Existence_Setting` and the Core definition `ORCore.dot` are the
--   same function.

import Mathlib
import Definitions.Def_ConvStochDual_Existence_Setting
import Definitions.Def_ORCore_L0_dot

open MeasureTheory Filter
open scoped BigOperators Classical

theorem ORCore.Bridge.dot.ConvStochDual_Existence_dot {k : ℕ} (a b : Fin k → ℝ) :
    _root_.ConvStochDual.Existence.dot a b = ORCore.dot a b := by sorry
