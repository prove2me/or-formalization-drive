-- Prove2me | solution 1 for ORCore.Bridge.IsStochastic.LowRankMarkov_RankMLE_IsStochastic

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_IsStochastic

open Matrix

theorem solution {p : ℕ} (P : Matrix (Fin p) (Fin p) ℝ) :
    _root_.LowRankMarkov.RankMLE.IsStochastic P ↔ ORCore.IsStochastic P :=
  Iff.rfl
