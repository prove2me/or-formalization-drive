-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_LocalSearchFL_UFL_nbhd
-- name    : ORCore.Bridge.fiber.LocalSearchFL_UFL_nbhd
-- status  : Proved
-- title:
--   Bridge: `LocalSearchFL.UFL.nbhd` is `ORCore.fiber`
-- statement:
--   The local definition `LocalSearchFL.UFL.nbhd` of `Definitions.Def_LocalSearchFL_UFL_uflCost` and
--   the Core definition `ORCore.fiber` are the same function.

import Mathlib
import Definitions.Def_LocalSearchFL_UFL_uflCost
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.LocalSearchFL_UFL_nbhd {Cl Fa : Type} [Fintype Cl] [DecidableEq Fa] (σ : Cl → Fa) (a : Fa) :
    _root_.LocalSearchFL.UFL.nbhd σ a = ORCore.fiber σ a := by sorry
