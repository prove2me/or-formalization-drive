-- Prove2me | solution 1 for ORCore.Bridge.sumOn.GenericBudgets_AlmostEqual_price

import Mathlib
import Definitions.Def_GenericBudgets_AlmostEqual_Setting
import Definitions.Def_ORCore_L0_sumOn

open Finset

theorem solution {m : ℕ} (p : Fin m → ℝ) (S : Finset (Fin m)) :
    _root_.GenericBudgets.AlmostEqual.price p S = ORCore.sumOn p S :=
  rfl
