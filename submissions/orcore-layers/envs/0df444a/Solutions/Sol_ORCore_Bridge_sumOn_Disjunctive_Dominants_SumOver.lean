-- Prove2me | solution 1 for ORCore.Bridge.sumOn.Disjunctive_Dominants_SumOver

import Mathlib
import Definitions.Def_Disjunctive_Dominants_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem solution {n : ℕ} (a : Fin n → ℝ) (S : Finset (Fin n)) :
    _root_.Disjunctive.Dominants.SumOver a S = ORCore.sumOn a S :=
  rfl
