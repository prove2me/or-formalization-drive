-- Prove2me | solution 1 for ORCore.Bridge.total.OAI_BinPackingGap_FractionalCover_objective

import Mathlib
import Definitions.Def_BinPackingGap
import Definitions.Def_ORCore_L0_total

open scoped BigOperators
open Set

theorem solution {C : Type*} [Fintype C] (w : C → ℝ) :
    _root_.OAI.BinPackingGap.FractionalCover.objective w = ORCore.total w :=
  rfl
