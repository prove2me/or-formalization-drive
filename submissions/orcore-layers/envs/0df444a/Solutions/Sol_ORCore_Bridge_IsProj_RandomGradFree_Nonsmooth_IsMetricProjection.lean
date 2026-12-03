-- Prove2me | solution 1 for ORCore.Bridge.IsProj.RandomGradFree_Nonsmooth_IsMetricProjection

import Mathlib
import Definitions.Def_RandomGradFree_Nonsmooth_IsMetricProjection
import Definitions.Def_ORCore_L0_IsProj

theorem solution {E : Type*} [NormedAddCommGroup E] (Q : Set E) (y z : E) :
    _root_.RandomGradFree.Nonsmooth.IsMetricProjection Q y z ↔ ORCore.IsProj Q y z :=
  Iff.rfl
