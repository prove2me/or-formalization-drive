-- Prove2me | solution 1 for ORCore.Bridge.total.ChvatalPolytopes_SeriesParallel_primalValue

import Mathlib
import Definitions.Def_ChvatalPolytopes_SeriesParallel_OddCycleLP
import Definitions.Def_ORCore_L0_total

theorem solution {V : Type*} [Fintype V] (x : V → ℝ) :
    _root_.ChvatalPolytopes.SeriesParallel.primalValue x = ORCore.total x :=
  rfl
