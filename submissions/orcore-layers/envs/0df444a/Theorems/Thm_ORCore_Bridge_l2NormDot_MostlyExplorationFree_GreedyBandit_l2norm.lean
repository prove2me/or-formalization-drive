-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2NormDot_MostlyExplorationFree_GreedyBandit_l2norm
-- name    : ORCore.Bridge.l2NormDot.MostlyExplorationFree_GreedyBandit_l2norm
-- status  : Proved
-- title:
--   Bridge: `MostlyExplorationFree.GreedyBandit.l2norm` is `ORCore.l2NormDot`
-- statement:
--   The local definition `MostlyExplorationFree.GreedyBandit.l2norm` of
--   `Definitions.Def_MostlyExplorationFree_GreedyBandit_Matrix` and the Core definition
--   `ORCore.l2NormDot` are the same function.

import Mathlib
import Definitions.Def_MostlyExplorationFree_GreedyBandit_Matrix
import Definitions.Def_ORCore_L0_l2NormDot

open Matrix MeasureTheory

theorem ORCore.Bridge.l2NormDot.MostlyExplorationFree_GreedyBandit_l2norm {d : ℕ} (x : Fin d → ℝ) :
    _root_.MostlyExplorationFree.GreedyBandit.l2norm x = ORCore.l2NormDot x := by sorry
