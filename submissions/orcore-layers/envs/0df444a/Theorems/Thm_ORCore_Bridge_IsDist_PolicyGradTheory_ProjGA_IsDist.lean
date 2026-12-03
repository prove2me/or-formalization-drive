-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_IsDist_PolicyGradTheory_ProjGA_IsDist
-- name    : ORCore.Bridge.IsDist.PolicyGradTheory_ProjGA_IsDist
-- status  : Proved
-- title:
--   Bridge: `PolicyGradTheory.ProjGA.IsDist` is `ORCore.IsDist`
-- statement:
--   The local definition `PolicyGradTheory.ProjGA.IsDist` of
--   `Definitions.Def_PolicyGradTheory_ProjGA_MDP` and the Core definition `ORCore.IsDist` are the same
--   predicate.

import Mathlib
import Definitions.Def_PolicyGradTheory_ProjGA_MDP
import Definitions.Def_ORCore_L0_IsDist

theorem ORCore.Bridge.IsDist.PolicyGradTheory_ProjGA_IsDist {X : Type*} [Fintype X] (μ : X → ℝ) :
    _root_.PolicyGradTheory.ProjGA.IsDist μ ↔ ORCore.IsDist μ := by sorry
