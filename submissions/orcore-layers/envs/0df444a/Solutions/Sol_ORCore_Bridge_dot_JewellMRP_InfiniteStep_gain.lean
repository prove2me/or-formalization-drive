-- Prove2me | solution 1 for ORCore.Bridge.dot.JewellMRP_InfiniteStep_gain

import Mathlib
import Definitions.Def_JewellMRP_InfiniteStep_Model
import Definitions.Def_ORCore_L0_dot

open Matrix

theorem solution {S : Type*} [Fintype S] [DecidableEq S] (π ρ : S → ℝ) :
    _root_.JewellMRP.InfiniteStep.gain π ρ = ORCore.dot π ρ :=
  rfl
