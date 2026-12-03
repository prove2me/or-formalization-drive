-- Prove2me | solution 1 for ORCore.Bridge.total.MatousekLP_Codes_delsarteObjective

import Mathlib
import Definitions.Def_MatousekLP_Codes_DelsarteLP
import Definitions.Def_ORCore_L0_total

open Finset

theorem solution {n : ℕ} (x : Fin (n + 1) → ℝ) :
    _root_.MatousekLP.Codes.delsarteObjective x = ORCore.total x :=
  rfl
