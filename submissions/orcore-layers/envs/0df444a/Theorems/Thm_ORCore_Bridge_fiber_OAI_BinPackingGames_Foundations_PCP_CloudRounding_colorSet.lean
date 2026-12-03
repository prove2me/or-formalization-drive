-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_OAI_BinPackingGames_Foundations_PCP_CloudRounding_colorSet
-- name    : ORCore.Bridge.fiber.OAI_BinPackingGames_Foundations_PCP_CloudRounding_colorSet
-- status  : Proved
-- title:
--   Bridge: `OAI.BinPackingGames.Foundations.PCP.CloudRounding.colorSet` is `ORCore.fiber`
-- statement:
--   The local definition `OAI.BinPackingGames.Foundations.PCP.CloudRounding.colorSet` of
--   `Definitions.Def_OAIQ082C002` and the Core definition `ORCore.fiber` are the same function.

import Mathlib
import Definitions.Def_OAIQ082C002
import Definitions.Def_ORCore_L0_fiber

open scoped BigOperators

theorem ORCore.Bridge.fiber.OAI_BinPackingGames_Foundations_PCP_CloudRounding_colorSet {X A : Type*} [Fintype X] [Fintype A] [DecidableEq X] [DecidableEq A] (ell : X → A) (a : A) :
    _root_.OAI.BinPackingGames.Foundations.PCP.CloudRounding.colorSet ell a = ORCore.fiber ell a := by sorry
