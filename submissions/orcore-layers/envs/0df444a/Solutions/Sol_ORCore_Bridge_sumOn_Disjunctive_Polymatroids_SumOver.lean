-- Prove2me | solution 1 for ORCore.Bridge.sumOn.Disjunctive_Polymatroids_SumOver

import Mathlib
import Definitions.Def_Disjunctive_Polymatroids_Basic
import Definitions.Def_ORCore_L0_sumOn

theorem solution {n : ℕ} (x : Fin n → ℝ) (A : Finset (Fin n)) :
    _root_.Disjunctive.Polymatroids.SumOver x A = ORCore.sumOn x A :=
  rfl
