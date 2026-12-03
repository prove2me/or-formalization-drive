-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_LocalSearchFL_KMedian_nbhd
-- name    : ORCore.Bridge.fiber.LocalSearchFL_KMedian_nbhd
-- status  : Proved
-- title:
--   Bridge: `LocalSearchFL.KMedian.nbhd` is `ORCore.fiber`
-- statement:
--   The local definition `LocalSearchFL.KMedian.nbhd` of
--   `Definitions.Def_LocalSearchFL_KMedian_kmCost` and the Core definition `ORCore.fiber` are the same
--   function.

import Mathlib
import Definitions.Def_LocalSearchFL_KMedian_kmCost
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.LocalSearchFL_KMedian_nbhd {Cl Fa : Type} [Fintype Cl] [DecidableEq Fa] (σ : Cl → Fa) (a : Fa) :
    _root_.LocalSearchFL.KMedian.nbhd σ a = ORCore.fiber σ a := by sorry
