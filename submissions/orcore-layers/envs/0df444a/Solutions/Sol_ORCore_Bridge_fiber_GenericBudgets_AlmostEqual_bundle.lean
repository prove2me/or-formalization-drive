-- Prove2me | solution 1 for ORCore.Bridge.fiber.GenericBudgets_AlmostEqual_bundle

import Mathlib
import Definitions.Def_GenericBudgets_AlmostEqual_Setting
import Definitions.Def_ORCore_L0_fiber

open Finset

theorem solution {m n : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.GenericBudgets.AlmostEqual.bundle σ i = ORCore.fiber σ i :=
  rfl
