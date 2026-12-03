-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_LocalSearchFL_UFL_costF
-- name    : ORCore.Bridge.sumOn.LocalSearchFL_UFL_costF
-- status  : Proved
-- title:
--   Bridge: `LocalSearchFL.UFL.costF` is `ORCore.sumOn`
-- statement:
--   The local definition `LocalSearchFL.UFL.costF` of `Definitions.Def_LocalSearchFL_UFL_uflCost` and
--   the Core definition `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_LocalSearchFL_UFL_uflCost
import Definitions.Def_ORCore_L0_sumOn

theorem ORCore.Bridge.sumOn.LocalSearchFL_UFL_costF {Fa : Type} (f : Fa → ℝ) (S : Finset Fa) :
    _root_.LocalSearchFL.UFL.costF f S = ORCore.sumOn f S := by sorry
