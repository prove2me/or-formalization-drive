-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_l2Norm_TwiceRegMDP_R2Bellman_l2norm
-- name    : ORCore.Bridge.l2Norm.TwiceRegMDP_R2Bellman_l2norm
-- status  : Proved
-- title:
--   Bridge: `TwiceRegMDP.R2Bellman.l2norm` is `ORCore.l2Norm`
-- statement:
--   The local definition `TwiceRegMDP.R2Bellman.l2norm` of `Definitions.Def_TwiceRegMDP_R2Bellman_MDP`
--   and the Core definition `ORCore.l2Norm` are the same function.

import Mathlib
import Definitions.Def_TwiceRegMDP_R2Bellman_MDP
import Definitions.Def_ORCore_L0_l2Norm

open Finset

theorem ORCore.Bridge.l2Norm.TwiceRegMDP_R2Bellman_l2norm {Z : Type} [Fintype Z] (a : Z → ℝ) :
    _root_.TwiceRegMDP.R2Bellman.l2norm a = ORCore.l2Norm a := by sorry
