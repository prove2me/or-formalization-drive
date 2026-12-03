-- Prove2me | solution 1 for ORCore.Bridge.fiber.GenericBudgets_MaximinShare_bundle

import Mathlib
import Definitions.Def_GenericBudgets_MaximinShare_Setting
import Definitions.Def_ORCore_L0_fiber

theorem solution {n m : ℕ} (σ : Fin m → Fin n) (i : Fin n) :
    _root_.GenericBudgets.MaximinShare.bundle σ i = ORCore.fiber σ i :=
  rfl
