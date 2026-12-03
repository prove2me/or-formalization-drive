-- Prove2me | solution 1 for ORCore.Bridge.sumIcc.ProductFraming_Nest_EminTail

import Mathlib
import Definitions.Def_ProductFraming_Nest_Program
import Definitions.Def_ORCore_L0_sumIcc

open Finset

theorem solution (Λ : ℕ → ℝ) (x : ℕ) :
    _root_.ProductFraming.Nest.EminTail Λ x = ORCore.sumIcc Λ x :=
  rfl
