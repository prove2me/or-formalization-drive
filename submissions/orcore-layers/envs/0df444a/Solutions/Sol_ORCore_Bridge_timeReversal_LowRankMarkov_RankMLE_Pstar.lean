-- Prove2me | solution 1 for ORCore.Bridge.timeReversal.LowRankMarkov_RankMLE_Pstar

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_timeReversal

open Matrix

theorem solution {p : ℕ} (π : Fin p → ℝ) (P : Matrix (Fin p) (Fin p) ℝ) :
    _root_.LowRankMarkov.RankMLE.Pstar π P = ORCore.timeReversal P π :=
  rfl
