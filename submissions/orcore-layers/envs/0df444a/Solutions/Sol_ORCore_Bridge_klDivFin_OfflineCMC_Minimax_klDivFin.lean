-- Prove2me | solution 1 for ORCore.Bridge.klDivFin.OfflineCMC_Minimax_klDivFin

import Mathlib
import Definitions.Def_OfflineCMC_Minimax_HardFamily
import Definitions.Def_ORCore_L0_klDivFin

open MeasureTheory

theorem solution {α : Type*} [Fintype α] (P Q : α → ℝ) :
    _root_.OfflineCMC.Minimax.klDivFin P Q = ORCore.klDivFin P Q :=
  rfl
