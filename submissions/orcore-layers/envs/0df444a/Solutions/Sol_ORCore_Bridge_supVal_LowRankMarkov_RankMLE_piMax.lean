-- Prove2me | solution 1 for ORCore.Bridge.supVal.LowRankMarkov_RankMLE_piMax

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_supVal

open Matrix

theorem solution {p : ℕ} (π : Fin p → ℝ) :
    _root_.LowRankMarkov.RankMLE.piMax π = ORCore.supVal π :=
  rfl
