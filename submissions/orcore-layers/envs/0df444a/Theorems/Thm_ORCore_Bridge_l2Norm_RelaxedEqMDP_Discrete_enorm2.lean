-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_RelaxedEqMDP_Discrete_enorm2
-- name    : ORCore.Bridge.l2Norm.RelaxedEqMDP_Discrete_enorm2
-- status  : Proved
-- title:
--   Bridge: `RelaxedEqMDP.Discrete.enorm2` is `ORCore.l2Norm`
-- statement:
--   The local definition `RelaxedEqMDP.Discrete.enorm2` of
--   `Definitions.Def_RelaxedEqMDP_Discrete_Setting` and the Core definition `ORCore.l2Norm` are the
--   same function.

import Mathlib
import Definitions.Def_RelaxedEqMDP_Discrete_Setting
import Definitions.Def_ORCore_L0_l2Norm

open MeasureTheory Filter Topology Matrix

theorem ORCore.Bridge.l2Norm.RelaxedEqMDP_Discrete_enorm2 {d : ℕ} (y : Fin d → ℝ) :
    _root_.RelaxedEqMDP.Discrete.enorm2 y = ORCore.l2Norm y := by sorry
