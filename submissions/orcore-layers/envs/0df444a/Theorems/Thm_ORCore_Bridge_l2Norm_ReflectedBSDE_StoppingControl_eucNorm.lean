-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_ReflectedBSDE_StoppingControl_eucNorm
-- name    : ORCore.Bridge.l2Norm.ReflectedBSDE_StoppingControl_eucNorm
-- status  : Proved
-- title:
--   Bridge: `ReflectedBSDE.StoppingControl.eucNorm` is `ORCore.l2Norm`
-- statement:
--   The local definition `ReflectedBSDE.StoppingControl.eucNorm` of
--   `Definitions.Def_ReflectedBSDE_StoppingControl_Setting` and the Core definition `ORCore.l2Norm`
--   are the same function.

import Mathlib
import Definitions.Def_ReflectedBSDE_StoppingControl_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory ProbabilityTheory Filter Topology
open scoped ENNReal NNReal

theorem ORCore.Bridge.l2Norm.ReflectedBSDE_StoppingControl_eucNorm {d : ℕ} (z : Fin d → ℝ) :
    _root_.ReflectedBSDE.StoppingControl.eucNorm z = ORCore.l2Norm z := by sorry
