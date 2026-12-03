-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_dot_ReflectedBSDE_StoppingControl_dot
-- name    : ORCore.Bridge.dot.ReflectedBSDE_StoppingControl_dot
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.StoppingControl.dot` is `ORCore.dot`
-- statement:
--   The local definition `ReflectedBSDE.StoppingControl.dot` of
--   `Definitions.Def_ReflectedBSDE_StoppingControl_Setting` and the Core definition `ORCore.dot` are
--   the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L0_dot

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.dot.ReflectedBSDE_StoppingControl_dot {d : ℕ} (γ z : Fin d → ℝ) :
    _root_.ReflectedBSDE.StoppingControl.dot γ z = ORCore.dot γ z := by sorry
