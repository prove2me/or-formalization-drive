-- Prove2me | solution 1 for ORCore.Bridge.l1Norm.RegLearnGames_TotalRegret_l1

import Mathlib
import Definitions.Def_RegLearnGames_TotalRegret_Setting
import Definitions.Def_ORCore_L0_l1Norm

open Finset

theorem solution {d : ℕ} (v : Fin d → ℝ) :
    _root_.RegLearnGames.TotalRegret.l1 v = ORCore.l1Norm v :=
  rfl
