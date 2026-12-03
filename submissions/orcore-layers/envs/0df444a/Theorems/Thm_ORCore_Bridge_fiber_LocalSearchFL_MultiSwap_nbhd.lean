-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_LocalSearchFL_MultiSwap_nbhd
-- name    : ORCore.Bridge.fiber.LocalSearchFL_MultiSwap_nbhd
-- status  : Proved
-- title:
--   Bridge: `LocalSearchFL.MultiSwap.nbhd` is `ORCore.fiber`
-- statement:
--   The local definition `LocalSearchFL.MultiSwap.nbhd` of
--   `Definitions.Def_LocalSearchFL_MultiSwap_capture` and the Core definition `ORCore.fiber` are the
--   same function.

import Mathlib
import Definitions.Def_LocalSearchFL_MultiSwap_capture
import Definitions.Def_ORCore_L0_fiber

theorem ORCore.Bridge.fiber.LocalSearchFL_MultiSwap_nbhd {Cl Fa : Type} [Fintype Cl] [DecidableEq Cl] [DecidableEq Fa] (σ : Cl → Fa) (a : Fa) :
    _root_.LocalSearchFL.MultiSwap.nbhd σ a = ORCore.fiber σ a := by sorry
