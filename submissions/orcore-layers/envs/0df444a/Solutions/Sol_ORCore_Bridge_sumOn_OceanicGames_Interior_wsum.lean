-- Prove2me | solution 1 for ORCore.Bridge.sumOn.OceanicGames_Interior_wsum

import Mathlib
import Definitions.Def_OceanicGames_Interior_Basic
import Definitions.Def_ORCore_L0_sumOn

open MeasureTheory

theorem solution {m : ℕ} (w : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.OceanicGames.Interior.wsum w S = ORCore.sumOn w S :=
  rfl
