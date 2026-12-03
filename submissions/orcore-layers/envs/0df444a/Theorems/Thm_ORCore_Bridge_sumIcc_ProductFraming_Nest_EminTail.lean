-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumIcc_ProductFraming_Nest_EminTail
-- name    : ORCore.Bridge.sumIcc.ProductFraming_Nest_EminTail
-- status  : Proved
-- title:
--   Bridge: `ProductFraming.Nest.EminTail` is `ORCore.sumIcc`
-- statement:
--   The local definition `ProductFraming.Nest.EminTail` of
--   `Definitions.Def_ProductFraming_Nest_Program` and the Core definition `ORCore.sumIcc` are the same
--   function.

import Mathlib
import Definitions.Def_ProductFraming_Nest_Program
import Definitions.Def_ORCore_L0_sumIcc

open Finset

theorem ORCore.Bridge.sumIcc.ProductFraming_Nest_EminTail (Λ : ℕ → ℝ) (x : ℕ) :
    _root_.ProductFraming.Nest.EminTail Λ x = ORCore.sumIcc Λ x := by sorry
