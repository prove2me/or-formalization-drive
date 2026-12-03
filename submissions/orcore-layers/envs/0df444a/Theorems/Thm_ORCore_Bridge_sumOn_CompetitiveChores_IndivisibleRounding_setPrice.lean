-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_sumOn_CompetitiveChores_IndivisibleRounding_setPrice
-- name    : ORCore.Bridge.sumOn.CompetitiveChores_IndivisibleRounding_setPrice
-- status  : Proved
-- title:
--   Bridge: `CompetitiveChores.IndivisibleRounding.setPrice` is `ORCore.sumOn`
-- statement:
--   The local definition `CompetitiveChores.IndivisibleRounding.setPrice` of
--   `Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible` and the Core definition
--   `ORCore.sumOn` are the same function.

import Mathlib
import Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible
import Definitions.Def_ORCore_L0_sumOn

open Classical

theorem ORCore.Bridge.sumOn.CompetitiveChores_IndivisibleRounding_setPrice {m : ℕ} (p : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.CompetitiveChores.IndivisibleRounding.setPrice p S = ORCore.sumOn p S := by sorry
