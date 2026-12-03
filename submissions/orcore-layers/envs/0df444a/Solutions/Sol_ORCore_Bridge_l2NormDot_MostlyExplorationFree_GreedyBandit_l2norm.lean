-- Prove2me | solution 1 for ORCore.Bridge.l2NormDot.MostlyExplorationFree_GreedyBandit_l2norm

import Mathlib
import Definitions.Def_MostlyExplorationFree_GreedyBandit_Matrix
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix MeasureTheory

theorem solution {d : ℕ} (x : Fin d → ℝ) :
    _root_.MostlyExplorationFree.GreedyBandit.l2norm x = ORCore.l2NormDot x :=
  rfl
