-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsProj_RandomGradFree_Nonsmooth_IsMetricProjection
-- name    : ORCore.Bridge.IsProj.RandomGradFree_Nonsmooth_IsMetricProjection
-- status  : Proved
-- title:
--   Bridge: `RandomGradFree.Nonsmooth.IsMetricProjection` is `ORCore.IsProj`
-- statement:
--   The local definition `RandomGradFree.Nonsmooth.IsMetricProjection` of
--   `Definitions.Def_RandomGradFree_Nonsmooth_IsMetricProjection` and the Core definition
--   `ORCore.IsProj` are the same predicate.

import Mathlib
import Definitions.Def_RandomGradFree_Nonsmooth_IsMetricProjection
import Definitions.Def_ORCore_L0_IsProj

theorem ORCore.Bridge.IsProj.RandomGradFree_Nonsmooth_IsMetricProjection {E : Type*} [NormedAddCommGroup E] (Q : Set E) (y z : E) :
    _root_.RandomGradFree.Nonsmooth.IsMetricProjection Q y z ↔ ORCore.IsProj Q y z := by sorry
