-- Prove2me | solution 1 for ORCore.Bridge.IsDist.PLCMarkets_ExactCover_ADMarket_InSimplex

import Mathlib
import Definitions.Def_PLCMarkets_ExactCover_ADMarket
import Definitions.Def_ORCore_L0_IsDist

theorem solution {G : Type} [Fintype G] (p : G → ℝ) :
    _root_.PLCMarkets.ExactCover.ADMarket.InSimplex p ↔ ORCore.IsDist p :=
  Iff.rfl
