-- Prove2me | solution 1 for ORCore.Bridge.partialSum.AsympCalib_Main_nTilde

import Mathlib
import Definitions.Def_AsympCalib_Main_Setting
import Definitions.Def_ORCore_L0_partialSum

theorem solution (k : ℕ) (μ : ℕ → Fin (k + 1) → ℝ) (t : ℕ) (i : Fin (k + 1)) :
    _root_.AsympCalib.Main.nTilde k μ t i = ORCore.partialSum μ t i :=
  rfl
