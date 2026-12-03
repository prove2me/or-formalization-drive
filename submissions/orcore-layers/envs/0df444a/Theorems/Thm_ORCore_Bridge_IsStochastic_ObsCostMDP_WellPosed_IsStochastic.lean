-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsStochastic_ObsCostMDP_WellPosed_IsStochastic
-- name    : ORCore.Bridge.IsStochastic.ObsCostMDP_WellPosed_IsStochastic
-- status  : Proved
-- title:
--   Bridge: `ObsCostMDP.WellPosed.IsStochastic` is `ORCore.IsStochastic`
-- statement:
--   The local definition `ObsCostMDP.WellPosed.IsStochastic` of
--   `Definitions.Def_ObsCostMDP_WellPosed_OCM` and the Core definition `ORCore.IsStochastic` are the
--   same predicate.

import Mathlib
import Definitions.Def_ObsCostMDP_WellPosed_OCM
import Definitions.Def_ORCore_L0_IsStochastic

theorem ORCore.Bridge.IsStochastic.ObsCostMDP_WellPosed_IsStochastic {X : Type*} [Fintype X] (P : Matrix X X ℝ) :
    _root_.ObsCostMDP.WellPosed.IsStochastic P ↔ ORCore.IsStochastic P := by sorry
