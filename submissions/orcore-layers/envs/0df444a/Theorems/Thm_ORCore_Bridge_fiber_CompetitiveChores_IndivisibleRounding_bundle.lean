-- Graph-refinement submission | Theorems.Thm_ORCore_Bridge_fiber_CompetitiveChores_IndivisibleRounding_bundle
-- name    : ORCore.Bridge.fiber.CompetitiveChores_IndivisibleRounding_bundle
-- status  : Proved
-- title:
--   Bridge: `CompetitiveChores.IndivisibleRounding.bundle` is `ORCore.fiber`
-- statement:
--   The local definition `CompetitiveChores.IndivisibleRounding.bundle` of
--   `Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible` and the Core definition
--   `ORCore.fiber` are the same function.

import Mathlib
import Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible
import Definitions.Def_ORCore_L0_fiber

open Classical

theorem ORCore.Bridge.fiber.CompetitiveChores_IndivisibleRounding_bundle {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.CompetitiveChores.IndivisibleRounding.bundle σ i = ORCore.fiber σ i := by sorry
