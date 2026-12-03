-- Prove2me | solution 1 for ORCore.Bridge.fiber.CompetitiveChores_IndivisibleRounding_bundle

import Mathlib
import Definitions.Def_CompetitiveChores_IndivisibleRounding_Indivisible
import Definitions.Def_ORCore_L0_fiber

open Classical

theorem solution {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.CompetitiveChores.IndivisibleRounding.bundle σ i = ORCore.fiber σ i :=
  rfl
