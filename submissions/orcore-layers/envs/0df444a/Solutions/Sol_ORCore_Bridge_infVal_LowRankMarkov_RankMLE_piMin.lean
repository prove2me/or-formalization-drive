-- Prove2me | solution 1 for ORCore.Bridge.infVal.LowRankMarkov_RankMLE_piMin

import Mathlib
import Definitions.Def_LowRankMarkov_RankMLE_Chain
import Definitions.Def_ORCore_L0_infVal

open Matrix

theorem solution {p : ℕ} (π : Fin p → ℝ) :
    _root_.LowRankMarkov.RankMLE.piMin π = ORCore.infVal π :=
  rfl
