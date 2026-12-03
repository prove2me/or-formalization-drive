-- Prove2me | solution 1 for ORCore.Bridge.fiber.OAI_BinPackingGames_Foundations_PCP_CloudRounding_colorSet

import Mathlib
import Definitions.Def_OAIQ082C002
import Definitions.Def_ORCore_L0_fiber

open scoped BigOperators

theorem solution {X A : Type*} [Fintype X] [Fintype A] [DecidableEq X] [DecidableEq A] (ell : X → A) (a : A) :
    _root_.OAI.BinPackingGames.Foundations.PCP.CloudRounding.colorSet ell a = ORCore.fiber ell a :=
  rfl
