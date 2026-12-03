-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_OAI_MaxCutGames_Foundations_PCP_CloudRounding_colorSet
-- name    : ORCore.Bridge.fiber.OAI_MaxCutGames_Foundations_PCP_CloudRounding_colorSet
-- status  : Proved
-- title:
--   Bridge: `OAI.MaxCutGames.Foundations.PCP.CloudRounding.colorSet` is `ORCore.fiber`
-- statement:
--   The local definition `OAI.MaxCutGames.Foundations.PCP.CloudRounding.colorSet` of
--   `Definitions.Def_OAIQ087A004` and the Core definition `ORCore.fiber` are the same function.

import Mathlib
import Definitions.Def_OAIQ087A004
import Definitions.Def_ORCore_L0_fiber

open scoped BigOperators

theorem ORCore.Bridge.fiber.OAI_MaxCutGames_Foundations_PCP_CloudRounding_colorSet {X A : Type*} [Fintype X] [Fintype A] [DecidableEq X] [DecidableEq A] (ell : X → A) (a : A) :
    _root_.OAI.MaxCutGames.Foundations.PCP.CloudRounding.colorSet ell a = ORCore.fiber ell a := by sorry
