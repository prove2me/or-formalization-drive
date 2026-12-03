-- Prove2me | solution 1 for ORCore.Bridge.IsDist.BoundedEntropyGames_ConvRate_IsPMF

import Mathlib
import Definitions.Def_BoundedEntropyGames_ConvRate_Setting
import Definitions.Def_ORCore_L0_IsDist

theorem solution {T : Type*} [Fintype T] (p : T → ℝ) :
    _root_.BoundedEntropyGames.ConvRate.IsPMF p ↔ ORCore.IsDist p :=
  Iff.rfl
